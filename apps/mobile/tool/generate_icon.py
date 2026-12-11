from pathlib import Path
import struct
import zlib

SIZE = 256
BG = (11, 18, 32)
OUT = Path(__file__).resolve().parent / "nexora-icon.png"

def inside_polygon(x, y, points):
    hit = False
    j = len(points) - 1
    for i, (xi, yi) in enumerate(points):
        xj, yj = points[j]
        if ((yi > y) != (yj > y)):
            cross = (xj - xi) * (y - yi) / ((yj - yi) or 1e-9) + xi
            if x < cross:
                hit = not hit
        j = i
    return hit

def chunk(kind, data):
    return (struct.pack(">I", len(data)) + kind + data +
            struct.pack(">I", zlib.crc32(kind + data) & 0xffffffff))

def pixel(x, y):
    # Rounded dark tile.
    if 18 <= x < 238 and 18 <= y < 238:
        cx = 36 if x < 36 else 220 if x >= 220 else x
        cy = 36 if y < 36 else 220 if y >= 220 else y
        if (cx - x) ** 2 + (cy - y) ** 2 <= 18 ** 2:
            t = y / SIZE
            return (18, int(39 - 8*t), int(59 + 15*t))
    # N glyph.
    points = [(67, 69), (93, 69), (164, 157), (164, 69),
              (190, 69), (190, 187), (164, 187), (93, 99),
              (93, 187), (67, 187)]
    if inside_polygon(x, y, points):
        t = max(0.0, min(1.0, (y - 69) / 118))
        a, b = (53, 198, 176), (50, 118, 213)
        return tuple(round(a[i]*(1-t) + b[i]*t) for i in range(3))
    if (x - 196) ** 2 + (y - 59) ** 2 <= 9 ** 2:
        return (53, 198, 176)
    return BG

rows = bytearray()
for y in range(SIZE):
    rows.append(0)
    for x in range(SIZE):
        rows.extend(pixel(x, y))
raw = b"\x89PNG\r\n\x1a\n"
raw += chunk(b"IHDR", struct.pack(">2I5B", SIZE, SIZE, 8, 2, 0, 0, 0))
raw += chunk(b"IDAT", zlib.compress(bytes(rows), 9))
raw += chunk(b"IEND", b"")
OUT.write_bytes(raw)
print("Generated " + str(OUT))
