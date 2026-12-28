"""Builds the picture src/09_symbols.lua carries: 10 Lucide icons (ISC licence, lucide.dev) and the timer's pixels.

    python3 tools/art/symbols.py symbols.png src/09_symbols.lua

symbols.png is a 400 x 40 white-on-black strip, 40 px an icon. Under it lies one row of cells, 27 of 20 px,
which a notification shows less and less of as its time runs out.
"""
import base64, io, re, sys
from PIL import Image

LEVELS = [0, 90, 170, 255]
CELLS, CELL = 27, 20

icons = Image.open(sys.argv[1]).convert("L")
picture = Image.new("P", (CELLS * CELL, 40 + 8), 0)
picture.putpalette([255] * 3 * len(LEVELS))
for y in range(40):
    for x in range(icons.width):
        v = icons.getpixel((x, y))
        picture.putpixel((x, y), 0 if v < 45 else 1 if v < 130 else 2 if v < 215 else 3)
for cell in range(CELLS):
    for y in range(7):
        for x in range(15):
            corner = x in (0, 14) and y in (0, 6)
            picture.putpixel((cell * CELL + x, 40 + y), 1 if corner else 3)

out = io.BytesIO()
picture.save(out, "PNG", transparency=bytes(LEVELS), optimize=True, bits=2)
text = base64.b64encode(out.getvalue()).decode()
source = open(sys.argv[2]).read()
open(sys.argv[2], "w").write(re.sub(r'(SYMBOL_PNG = ")[^"]*', lambda m: m[1] + text, source))
print(len(out.getvalue()), "bytes,", len(text), "in the source")
