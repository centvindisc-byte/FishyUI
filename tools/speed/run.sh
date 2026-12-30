#!/usr/bin/env bash
# How much work FishyUI gives the engine, counted in a stand-in for the Roblox client. No Roblox needed, and the
# same build gives the same numbers on every machine. It does not measure frame rate; only a real device can.
#
#   tools/speed/run.sh [ref]          this checkout next to `ref` (default origin/main), and next to limits.txt.
#                                     Fails when a number is over its limit. This is the check a design update passes.
#   tools/speed/run.sh phone [ref]    the same numbers and limits on a phone, upright and then sideways, and turning it.
#   tools/speed/run.sh look [ref]     do both look and act the same, moment by moment? For changes that must not
#                                     be seen. A design update is meant to differ here; read it to see where.
#   tools/speed/run.sh look-phone [ref]   the same on a phone, both ways up.
#   tools/speed/run.sh test [ref]     does it do what it says? The checks in test*.luau, on both versions. Fails when
#                                     one doesn't hold in this checkout. ONLY=words runs those whose name has them.
#   tools/speed/run.sh fit            does everything fit? Every control, page and popup on 65 setups (screens, sizes, scales,
#                                     looks, long words, a screen that changes), measured by fit.luau: words cut off or on other words, buttons on
#                                     top of each other, uneven rows, edges that don't line up, what leaves the screen.
#                                     Fails when there is any. ONLY=long runs the setups whose name has that.
#   tools/speed/run.sh feel [ref]     how the controls move under a hand: lag, overshoot, time to rest, at 30 to 240 fps.
#   tools/speed/run.sh time [ref]     how long things take on this computer, in ms. Not exact, see time.luau.
#   tools/speed/run.sh compat [refs]  do scripts and saved configs of older versions still work? See compat.luau. Without
#                                     refs: the versions of main that players have had.
#
# Needs the `luau` command (github.com/luau-lang/luau/releases) on the PATH, or LUAU=/path/to/luau.
set -euo pipefail
cd "$(dirname "$0")"
root=$(cd ../.. && pwd)
luau=${LUAU:-$(command -v luau || true)}
[ -n "$luau" ] || { echo "luau not found: get it from github.com/luau-lang/luau/releases, or set LUAU"; exit 2; }

mode=numbers
case ${1:-} in look | look-phone | phone | test | fit | feel | time | compat) mode=$1; shift ;; esac
if [ $mode = compat ]; then refs=${*:-ec871f5 6670af5 e2709f5 4612aa5 c4b8a3f}; else refs=${1:-origin/main}; fi
for ref in $refs; do git -C "$root" rev-parse -q --verify "$ref^{commit}" >/dev/null || { echo "no such version: $ref"; exit 2; }; done

built=$(bash "$root/tools/build.sh" 2>&1) || { echo "$built"; exit 2; }
run=$(mktemp -d "$PWD/.run.XXXXXX")
trap 'rm -rf "$run"' EXIT
wrap() { printf 'return [======[\n'; cat; printf ']======]\n'; }
parts="library:Library.lua theme:addons/ThemeManager.lua save:addons/SaveManager.lua demo:examples/demo.lua"
pack() { # folder, version, or nothing for this checkout
  mkdir "$run/$1"
  for part in $parts; do
    if [ -n "${2:-}" ]; then git -C "$root" show "$2:${part#*:}"; else cat "$root/${part#*:}"; fi | wrap > "$run/$1/${part%%:*}.luau"
  done
  wrap < "$root/API.md" > "$run/$1/api.luau" # this checkout's for both: it only says what the calls do
  echo 'return { library = require("./library"), theme = require("./theme"), save = require("./save"), demo = require("./demo"), api = require("./api") }' > "$run/$1/all.luau"
}
pack now
if [ $mode = compat ]; then for ref in $refs; do pack "${ref//\//-}" "$ref"; done; else pack was "$ref"; fi

# Each part is a run of its own, so they go side by side.
one() { # name, what to run: at most a few at a time, so they don't starve each other
  while [ "$(jobs -rp | wc -l)" -ge "$(nproc 2>/dev/null || echo 4)" ]; do wait -n || true; done
  echo "$2" > "$run/$1.luau"
  "$luau" -O2 "$run/$1.luau" > "$run/$1.txt" 2>&1 &
}

if [[ $mode = look* ]]; then
  todo="load controls values theme window resize editor demo rare"
  if [ $mode = look-phone ]; then todo="up-phone side-phone up-values side-values up-theme side-theme up-editor side-editor up-demo side-demo"; fi
  for p in $todo; do
    screen=nil; case $p in up-* | side-*) screen="\"${p%-*}\"" ;; esac
    one "$p" "require(\"../look\")(require(\"./was/all\"), require(\"./now/all\"), \"${p#*-}\", $screen)"
  done
  wait
  for p in $todo; do cat "$run/$p.txt"; done
  exit
fi

if [ $mode = fit ]; then
  todo=
  while IFS='|' read -r name case; do
    [[ $name = *${ONLY:-}* ]] || continue
    todo="$todo $name"
    one "fit-$name" "for _, l in require(\"../fit\").run(require(\"./now/all\"), $case) do print(l) end print(\"done\")"
  done <<'SETUPS'
desk|{}
long|{long=true}
up|{screen="up"}
side|{screen="side"}
uplong|{screen="up",long=true}
sidelong|{screen="side",long=true}
s75|{scale=75}
s125|{scale=125}
s200|{scale=200,viewport={2560,1440}}
upbig|{screen="up",scale=150}
sidebig|{screen="side",scale=150}
upsmall|{screen="up",scale=75}
narrow|{size={600,400}}
slim|{slim=true}
narrowlong|{size={600,400},long=true}
wide|{size={1100,700},viewport={1920,1080}}
small|{viewport={800,600}}
frost|{theme="Frost"}
builder|{font="Merriweather"}
mono|{font="Mono"}
noimg|{images="fail"}
bigtext|{code="FISHY1.bDusk.sn120.sk28.sl3.sm900"}
smalltext|{code="FISHY1.bDusk.sn85.sk12.sl0"}
tiny-up|{screen="tiny-up"}
tiny-side|{screen="tiny-side"}
low-up|{screen="low-up"}
low-side|{screen="low-side"}
old-up|{screen="old-up"}
old-side|{screen="old-side"}
max-up|{screen="max-up"}
max-side|{screen="max-side"}
long-side|{screen="long-side"}
seven-up|{screen="seven-up"}
seven-side|{screen="seven-side"}
fold-up|{screen="fold-up"}
fold-side|{screen="fold-side"}
mini-up|{screen="mini-up"}
mini-side|{screen="mini-side"}
pad-up|{screen="pad-up"}
pad-side|{screen="pad-side"}
pro-up|{screen="pro-up"}
pro-side|{screen="pro-side"}
vga|{screen="vga"}
svga|{screen="svga"}
strip|{screen="strip"}
half|{screen="half"}
laptop|{screen="laptop"}
qhd|{screen="qhd"}
uhd|{screen="uhd"}
ultra|{screen="ultra"}
super|{screen="super"}
tall|{screen="tall"}
laptop150|{screen="laptop",scale=150}
svga150|{screen="svga",scale=150}
uhd200|{screen="uhd",scale=200}
pad150|{screen="pad-side",scale=150}
shrunk|{resize={{1920,1017},{800,560},{1366,705}}}
grown|{viewport={800,560},resize={{3840,2097}}}
turned|{screen="mini-up",resize={{1133,744},{744,1133}}}
unfolded|{screen="low-up",resize={{690,829},{829,690}}}
extras|{extras=true}
extraslong|{extras=true,long=true,size={600,400}}
extrasslim|{extras=true,slim=true}
extrasside|{extras=true,long=true,screen="side"}
extraspad|{extras=true,screen="pad-side",resize={{820,1180}}}
SETUPS
  wait
  # One line for each fault: how often it is seen, and where first.
  for name in $todo; do awk -v name="$name" '{ print name "\t" $0 }' "$run/fit-$name.txt"; done | awk -F'\t' '
    { ran[$1] = 1; last[$1] = $2 }
    $2 == "done" { next }
    { at = index($2, "  "); fault = at ? substr($2, at + 2) : $2; seen = $1 (at ? ", " substr($2, 1, at - 1) : "")
      if (!(fault in count)) { order[++n] = fault; where[fault] = seen }
      count[fault]++ }
    END { for (i = 1; i <= n; i++) printf "%5d x  %s\n          first in %s\n", count[order[i]], order[i], where[order[i]]
          for (s in ran) { setups++; if (last[s] != "done") { print "broke off: " s; n++ } }
          print setups + 0 " setups, " n + 0 " faults"; exit n || !setups ? 1 : 0 }'
  exit
fi

if [ $mode = compat ]; then
  for ref in $refs; do one "compat-${ref//\//-}" "for _, line in require(\"../compat\")(require(\"./${ref//\//-}/all\"), require(\"./now/all\")) do print((line:gsub(\"%s+\", \" \"))) end"; done
  wait
  bad=0
  for ref in $refs; do said="$run/compat-${ref//\//-}.txt"; if [ -s "$said" ]; then echo "$ref: broken"; sed 's/^/  /' "$said"; bad=1; else echo "$ref: scripts and configs still work"; fi; done
  exit $bad
fi

if [ $mode = feel ]; then
  for v in was now; do one "feel-$v" "for _, r in require(\"../feel\")(require(\"./$v/all\")) do print(r[1], (string.format(\"%.1f\", r[2])), r[3]) end"; done
  wait
  paste "$run/feel-was.txt" "$run/feel-now.txt" | awk -F'\t' -v ref="$ref" '
    BEGIN { printf "%-62s %9s %9s\n", "was: " ref, "was", "now" }
    NF < 6 { print; next } { printf "%-62s %9s %9s %s\n", $1, $2, $5, $3 }'
  exit
fi

if [ $mode = time ]; then # one after the other and in turn, so that both have the computer to themselves
  for go in 1 2 3; do for v in was now; do
    echo "for _, r in require(\"../time\")(require(\"./$v/all\")) do print(r[1], (string.format(\"%.2f\", r[2]))) end" > "$run/time.luau"
    "$luau" -O2 "$run/time.luau" > "$run/$v-$go.txt"
  done; done
  awk -F'\t' -v ref="$ref" '
    { v = FILENAME ~ /was-[0-9].txt$/ ? "was" : "now"; if (!($1 in seen)) { seen[$1] = 1; order[++n] = $1 }
      k = v SUBSEP $1; count[k]++; t[k, count[k]] = $2 }
    function middle(k,   a, b, c) { a = t[k, 1]; b = t[k, 2]; c = t[k, 3]; return a + b + c - (a > b ? (a > c ? a : c) : (b > c ? b : c)) - (a < b ? (a < c ? a : c) : (b < c ? b : c)) }
    END { printf "%-42s %9s %9s\n", "was: " ref ", ms", "was", "now"; for (i = 1; i <= n; i++) printf "%-42s %9.2f %9.2f\n", order[i], middle("was" SUBSEP order[i]), middle("now" SUBSEP order[i]) }
  ' "$run"/was-?.txt "$run"/now-?.txt
  exit
fi

if [ $mode = test ]; then
  for v in was now; do for p in 1 2 3 4; do one "test-$v-$p" "for _, r in require(\"../test\")(require(\"./$v/all\"), ${ONLY:+\"}${ONLY:-nil}${ONLY:+\"}, $p, 4) do print(if r.error then \"FAIL\" else \"ok\", r.name, ((r.error or \"\"):gsub(\"%s+\", \" \"))) end"; done; done
  wait
  for v in was now; do cat "$run/test-$v-"[1-4].txt > "$run/test-$v.txt"; done
  paste "$run/test-was.txt" "$run/test-now.txt" | awk -F'\t' -v ref="$ref" '
    NF < 5 { print; bad++; next }
    { n++; if ($4 != "ok") bad++; if ($1 != "ok" && $4 == "ok") fixed++
      printf "%-4s %-4s %s%s\n", $1, $4, $5, $4 == "ok" ? "" : "\n          " $6 }
    END { print n + 0 " checks, " bad + 0 " fail, " fixed + 0 " failed in " ref " and hold now"; exit bad ? 1 : 0 }'
  exit
fi

screens=desk; parts="tabs change use rest"
if [ $mode = phone ]; then screens="up side"; parts="$parts phone"; fi
for s in $screens; do for v in was now; do for p in $parts; do
  screen=nil; [ $s = desk ] || screen="\"$s\""
  one "$s-$v-$p" "local r = require(\"../speed\")(require(\"./$v/all\"), \"$p\", $screen)
for _, n in r.numbers do print(n[1], n[2]) end
for _, e in r.errors do print(\"ERROR\", (e.error:gsub(\"%s\", \" \"))) end"
done; done; done
wait
failed=0
for s in $screens; do
[ $s = desk ] || echo "== phone, $s"
for v in was now; do : > "$run/$v.txt"; for p in $parts; do cat "$run/$s-$v-$p.txt" >> "$run/$v.txt"; done; done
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
  END { for (k in limit) if (!(k in done) && k !~ /^(turn|scroll|resize)/) print "not measured: " k " (gone from this version, or the run broke off)"
        print bad ? bad " over the limit" : "within every limit"; exit bad ? 1 : 0 }
' limits.txt "$run/was.txt" "$run/now.txt" || failed=1
done
exit $failed
