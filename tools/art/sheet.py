"""Builds the one small picture the library carries: the pixel field for sliders and toggles, and the tab icons.

    python3 tools/art/sheet.py icons.png src/09_pixels.lua

icons.png is a 960 x 40 white-on-black strip of 24 Lucide icons (ISC licence, lucide.dev), 40 px a cell.
The field is six frames of 128 x 5 cells. It repeats every 64 cells, and the frames loop: light runs
through it evenly from left to right.
"""
import base64, io, math, random, re, sys
from PIL import Image

COLUMNS, REPEAT, ROWS, FRAMES, CELL = 128, 64, 5, 6, 8
LEVELS = [0, 40, 80, 125, 175, 235, 90, 170, 255]  # alpha; the last three are for the icons' soft edges

random.seed(11)
share = [[random.random() for _ in range(REPEAT)] for _ in range(ROWS)]
phase = [[random.uniform(-1.2, 1.2) for _ in range(REPEAT)] for _ in range(ROWS)]
sheet = Image.new("P", (COLUMNS * CELL, ROWS * CELL * FRAMES + 40), 0)
sheet.putpalette([255] * 3 * len(LEVELS))
for frame in range(FRAMES):
    for y in range(ROWS):
        for x in range(COLUMNS):
            own = share[y][x % REPEAT]
            if own > 0.72:
                continue
            wave = 0.5 + 0.5 * math.sin(2 * math.pi * (x / 8 - frame / FRAMES) + phase[y][x % REPEAT])
            level = max(0, min(5, round((0.10 + 0.90 * wave) * (1.15 - own * 0.9) * 5)))
            for j in range(1, CELL - 1):
                for i in range(1, CELL - 1):
                    sheet.putpixel((x * CELL + i, (frame * ROWS + y) * CELL + j), level)

icons = Image.open(sys.argv[1]).convert("L")
for y in range(40):
    for x in range(960):
        v = icons.getpixel((x, y))
        sheet.putpixel((x, ROWS * CELL * FRAMES + y), 0 if v < 45 else 6 if v < 130 else 7 if v < 215 else 8)

out = io.BytesIO()
sheet.save(out, "PNG", transparency=bytes(LEVELS), optimize=True, bits=4)
text = base64.b64encode(out.getvalue()).decode()
source = open(sys.argv[2]).read()
open(sys.argv[2], "w").write(re.sub(r'(SHEET_PNG = ")[^"]*', lambda m: m[1] + text, source))
print(len(out.getvalue()), "bytes,", len(text), "in the source")
if len(sys.argv) > 3:
    open(sys.argv[3], "wb").write(out.getvalue())
