#!/usr/bin/env bash
# Every sound of the library, measured: writes them to build/sounds/*.wav and prints how loud each comes out at the
# default volume. LUFS is the loudest 100 ms with the K weighting of ITU-R BS.1770 (how loud an ear finds it), peak is in
# dBFS, "clicks" is the largest jump at either end. Needs `luau`, and python3 with numpy.
set -euo pipefail
cd "$(dirname "$0")/.."
bash tools/build.sh > /dev/null
run=$(mktemp -d "$PWD/tools/speed/.run.XXXXXX")
trap 'rm -rf "$run"' EXIT
{ printf 'return [======[\n'; cat Library.lua; printf ']======]\n'; } > "$run/library.luau"
cat > "$run/sounds.luau" <<'L'
local C = require("../roblox").new({ images = "ok" })
C.out = function() end
local L = assert(C.env.loadstring(require("./library"), "=Library"))()
L.SoundVolume = 0.6
L:CreateWindow({ Title = "Sounds" })
math.randomseed(1)
for name in ("Hover Tick End Press ToggleOn ToggleOff Tab Open Close Lift Drop Deploy Ask Notify Success Warning Error"):gmatch("%S+") do
	for _ = 1, 30 do C.step(1 / 60) end
	local before = os.clock()
	L:PlaySound(name)
	local took = os.clock() - before
	for _ = 1, 20 do local at = os.clock() C.step(1 / 60) took = math.max(took, os.clock() - at) end
	local sound = C.env.game:GetService("SoundService"):FindFirstChild("FishyUI_" .. name)
	local data
	for path, body in C.files do if path:find("_" .. name .. ".wav", 1, true) then data = body end end
	assert(data, name .. " was not written")
	local out = {}
	for i = 1, #data, 4096 do table.insert(out, (data:sub(i, i + 4095):gsub(".", function(c) return string.format("%02x", c:byte()) end))) end
	print(name, sound.Volume, took * 1000, table.concat(out))
end
L
luau -O2 "$run/sounds.luau" > "$run/out.txt"
python3 - "$run/out.txt" <<'P'
import sys, wave, io, pathlib, numpy as np
out = pathlib.Path("build/sounds"); out.mkdir(parents=True, exist_ok=True)
def biquad(x, b, a):
    y = np.zeros_like(x); x1 = x2 = y1 = y2 = 0.0
    for i, v in enumerate(x):
        w = b[0]*v + b[1]*x1 + b[2]*x2 - a[1]*y1 - a[2]*y2
        x2, x1, y2, y1 = x1, v, y1, w; y[i] = w
    return y
def shelf(fs, f=1681.97, g=3.99984, q=0.70717):
    k = np.tan(np.pi*f/fs); vh = 10**(g/20); vb = vh**0.49966677
    a0 = 1+k/q+k*k
    return [(vh+vb*k/q+k*k)/a0, 2*(k*k-vh)/a0, (vh-vb*k/q+k*k)/a0], [1, 2*(k*k-1)/a0, (1-k/q+k*k)/a0]
def high(fs, f=38.1355, q=0.50033):
    k = np.tan(np.pi*f/fs); a0 = 1+k/q+k*k
    return [1, -2, 1], [1, 2*(k*k-1)/a0, (1-k/q+k*k)/a0]
print(f"{'':10} {'LUFS':>6} {'peak':>6} {'ms':>5} {'Hz':>5} {'clicks':>7} {'KB':>5} {'a frame':>8}")
for line in open(sys.argv[1]):
    name, volume, took, data = line.rstrip("\n").split("\t")
    data = bytes.fromhex(data); (out/f"{name}.wav").write_bytes(data)
    w = wave.open(io.BytesIO(data)); fs = w.getframerate()
    x = np.frombuffer(w.readframes(w.getnframes()), "<i2")/32768*float(volume)
    k = biquad(biquad(np.concatenate([x, np.zeros(fs//10)]), *shelf(fs)), *high(fs))
    n = fs//10; e = np.concatenate([[0], np.cumsum(k*k)])
    loud = -0.691+10*np.log10(max((e[n:]-e[:-n]).max()/n, 1e-12))
    env = np.abs(x); long = np.nonzero(env > env.max()*10**(-40/20))[0][-1]/fs*1000
    spec = np.abs(np.fft.rfft(x, 65536))**2; hz = (spec*np.fft.rfftfreq(65536, 1/fs)).sum()/spec.sum()
    print(f"{name:10} {loud:6.1f} {20*np.log10(env.max()):6.1f} {long:5.0f} {hz:5.0f} {max(abs(x[0]), abs(x[-1]))*32768:7.1f} {len(data)/1024:5.1f} {float(took):6.1f}ms")
P
