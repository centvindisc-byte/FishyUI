#!/usr/bin/env bash
# How much work FishyUI gives the engine, counted in a stand-in for the Roblox client. No Roblox needed, and the
# same build gives the same numbers on every machine. It does not measure frame rate; only a real device can.
#
#   tools/speed/run.sh [ref]          this checkout next to `ref` (default origin/main), and next to limits.txt.
#                                     Fails when a number is over its limit. This is the check a design update passes.
#   tools/speed/run.sh look [ref]     do both look and act the same, moment by moment? For changes that must not
#                                     be seen. A design update is meant to differ here; read it to see where.
#
# Needs the `luau` command (github.com/luau-lang/luau/releases) on the PATH, or LUAU=/path/to/luau.
set -euo pipefail
cd "$(dirname "$0")"
root=$(cd ../.. && pwd)
luau=${LUAU:-$(command -v luau || true)}
[ -n "$luau" ] || { echo "luau not found: get it from github.com/luau-lang/luau/releases, or set LUAU"; exit 2; }

mode=numbers
if [ "${1:-}" = look ]; then mode=look; shift; fi
ref=${1:-origin/main}
git -C "$root" rev-parse -q --verify "$ref^{commit}" >/dev/null || { echo "no such version: $ref"; exit 2; }

built=$(bash "$root/tools/build.sh" 2>&1) || { echo "$built"; exit 2; }
run=$(mktemp -d "$PWD/.run.XXXXXX")
trap 'rm -rf "$run"' EXIT
wrap() { printf 'return [======[\n'; cat; printf ']======]\n'; }
mkdir "$run/was" "$run/now"
for part in library:Library.lua theme:addons/ThemeManager.lua save:addons/SaveManager.lua demo:examples/demo.lua; do
  git -C "$root" show "$ref:${part#*:}" | wrap > "$run/was/${part%%:*}.luau"
  wrap < "$root/${part#*:}" > "$run/now/${part%%:*}.luau"
done
for v in was now; do
  echo 'return { library = require("./library"), theme = require("./theme"), save = require("./save"), demo = require("./demo") }' > "$run/$v/all.luau"
done

# Each part is a run of its own, so they go side by side.
if [ $mode = look ]; then
  parts="load controls values theme window demo rare"
  for p in $parts; do
    echo "require(\"../look\")(require(\"./was/all\"), require(\"./now/all\"), \"$p\")" > "$run/$p.luau"
    "$luau" -O2 "$run/$p.luau" > "$run/$p.txt" 2>&1 &
  done
  wait
  for p in $parts; do cat "$run/$p.txt"; done
  exit
fi

for v in was now; do for p in tabs change use rest; do
  cat > "$run/$v-$p.luau" <<LUA
local r = require("../speed")(require("./$v/all"), "$p")
for _, n in r.numbers do print(n[1], n[2]) end
for _, e in r.errors do print("ERROR", (e.error:gsub("%s", " "))) end
LUA
  "$luau" -O2 "$run/$v-$p.luau" > "$run/$v-$p.txt" 2>&1 &
done; done
wait
for v in was now; do cat "$run/$v"-{tabs,change,use,rest}.txt > "$run/$v.txt"; done
printf 'file.bytes\t%s\n' "$(git -C "$root" show "$ref:Library.lua" | wc -c)" >> "$run/was.txt"
printf 'file.bytes\t%s\n' "$(wc -c < "$root/Library.lua")" >> "$run/now.txt"

awk -F'\t' -v ref="$ref" '
  FILENAME ~ /limits.txt$/ { if ($0 !~ /^#/ && NF >= 2) { limit[$1] = $2; about[$1] = $3 } next }
  FILENAME ~ /was.txt$/ { was[$1] = $2; next }
  $1 == "ERROR" { print "ERROR while running: " $2; bad++; next }
  NF < 2 { print; bad++; next }
  !head++ { print "was: " ref; printf "%-34s %9s %9s %9s\n", "", "was", "now", "limit" }
  { over = ($1 in limit) && $2 + 0 > limit[$1] + 0
    if (over) bad++
    done[$1] = 1
    printf "%-34s %9s %9s %9s %s\n", $1, ($1 in was) ? was[$1] : "-", $2, ($1 in limit) ? limit[$1] : "-", over ? "OVER: " about[$1] : "" }
  END { for (k in limit) if (!(k in done)) print "not measured: " k " (gone from this version, or the run broke off)"
        print bad ? bad " over the limit" : "within every limit"; exit bad ? 1 : 0 }
' limits.txt "$run/was.txt" "$run/now.txt"
