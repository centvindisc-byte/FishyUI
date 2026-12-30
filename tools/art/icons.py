"""Builds the picture src/09_symbols.lua carries: 188 Lucide icons (lucide.dev, see LICENSE-LUCIDE) and the timer's pixels.

    python3 tools/art/icons.py tools/art/icons.png src/09_symbols.lua

icons.png is white on black, 16 icons of 40 px a row, in the order of ICON_NAMES in src/09_symbols.lua. Under them
lies one row of cells, 27 of 20 px, which a notification shows less and less of as its time runs out. With zopfli
installed (pip install zopfli) the picture comes out a fifth smaller.
"""
import base64, io, re, sys
from PIL import Image

LEVELS = [0, 90, 170, 255]  # alpha
CELLS, CELL = 27, 20

icons = Image.open(sys.argv[1]).convert("L")
height = icons.height
flat = Image.new("L", (icons.width, height + 8), 0)
flat.paste(icons.point(lambda v: 0 if v < 45 else 1 if v < 130 else 2 if v < 215 else 3), (0, 0))
for cell in range(CELLS):
    for y in range(7):
        for x in range(15):
            flat.putpixel((cell * CELL + x, height + y), 1 if x in (0, 14) and y in (0, 6) else 3)
picture = Image.frombytes("P", flat.size, flat.tobytes())
picture.putpalette([255] * 3 * len(LEVELS))

out = io.BytesIO()
picture.save(out, "PNG", transparency=bytes(LEVELS), optimize=True, bits=2)
data = out.getvalue()
try:
    import zopfli.png
    data = zopfli.png.optimize(data, num_iterations=30)
except ImportError:
    pass
text = base64.b64encode(data).decode()
source = open(sys.argv[2]).read()
open(sys.argv[2], "w").write(re.sub(r'(ICONS_PNG = ")[^"]*', lambda m: m[1] + text, source))
print(len(data), "bytes,", len(text), "in the source")
