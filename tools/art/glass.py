"""Builds the three small pictures the glass is made of, and writes them into src/04_materials.lua.

    python3 tools/art/glass.py src/04_materials.lua [folder to look at them in]

The light always comes from the top left. All are white, so the look gives them their color:
RIM     96 x 96, cut in nine (47, 47, 49, 49), for a corner of 36: the edge of a thick pane. A thin line where it catches
        the light, strongest on the corner that faces it and once more, fainter, on the one across; inside that a soft
        band, where the pane bends what lies behind it.
SHADOW  128 x 128, cut in nine (50, 50, 78, 78): a hollow ring, 28 wide round a corner of 18. Heavier below than above.
GLOW    64 x 64: a round spot of light. Its lower half is what falls in from above, its upper half what gathers below.
"""
import base64, io, re, sys
import numpy as np
from PIL import Image


def edge(size, inset, radius):
    """How far inside a rounded square each pixel lies, and which way its nearest edge faces."""
    c = np.arange(size) + 0.5 - size / 2
    x, y = np.meshgrid(c, c)
    half = size / 2 - inset - radius
    qx, qy = np.abs(x) - half, np.abs(y) - half
    outside = np.hypot(np.maximum(qx, 0), np.maximum(qy, 0))
    depth = radius - outside - np.minimum(np.maximum(qx, qy), 0)
    corner = (qx > 0) & (qy > 0)
    nx = np.where(corner, qx, np.where(qx > qy, 1, 0)) * np.sign(x)
    ny = np.where(corner, qy, np.where(qx > qy, 0, 1)) * np.sign(y)
    length = np.maximum(np.hypot(nx, ny), 1e-6)
    return depth, nx / length, ny / length


def rim():
    depth, nx, ny = edge(96, 0, 36)
    facing = -(nx * 0.6 + ny * 0.8)
    lit, across = np.maximum(facing, 0), np.maximum(-facing, 0)
    line = np.exp(-(((depth - 2.2) / 1.7) ** 2)) * (0.10 + 0.90 * lit ** 1.6 + 0.62 * across ** 3)
    band = np.clip(1 - depth / 17, 0, 1) ** 2 * (0.10 + 0.34 * lit + 0.16 * across)
    return np.where(depth > 0, np.clip(line + band, 0, 1), 0)


def shadow():
    depth, nx, ny = edge(128, 28, 18)
    out = np.maximum(-depth, 0)
    weight = 0.62 + 0.38 * ny
    reach = 28 * (0.72 + 0.28 * ny)
    fall = np.clip(1 - out / reach, 0, 1) ** 2.2
    return np.where(depth > 0.5, 0, fall * weight)


def glow():
    c = (np.arange(64) + 0.5) / 32 - 1
    x, y = np.meshgrid(c, c)
    return np.clip(1 - np.hypot(x, y), 0, 1) ** 2 * (3 - 2 * np.clip(1 - np.hypot(x, y), 0, 1))


def pack(alpha, levels):
    level = np.rint(alpha * (levels - 1)).astype(np.uint8)
    picture = Image.frombytes("P", level.shape[::-1], level.tobytes())
    picture.putpalette([255] * 3 * levels)
    out = io.BytesIO()
    picture.save(out, "PNG", transparency=bytes(round(i * 255 / (levels - 1)) for i in range(levels)), optimize=True, bits=4 if levels <= 16 else 8)
    data = out.getvalue()
    try:
        import zopfli.png
        data = zopfli.png.optimize(data, num_iterations=50)
    except ImportError:
        pass
    return data


source = open(sys.argv[1]).read()
for name, draw, levels in (("RIM", rim, 16), ("SHADOW", shadow, 48), ("GLOW", glow, 32)):
    data = pack(draw(), levels)
    text = base64.b64encode(data).decode()
    source, found = re.subn(r'(local %s_PNG = ")[^"]*' % name, lambda m: m[1] + text, source)
    print(name, len(data), "bytes,", len(text), "in the source", "" if found else "(no place for it)")
    if len(sys.argv) > 2:
        open(f"{sys.argv[2]}/{name.lower()}.png", "wb").write(data)
open(sys.argv[1], "w").write(source)
