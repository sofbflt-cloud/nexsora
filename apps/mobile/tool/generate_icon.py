from pathlib import Path
from PIL import Image, ImageDraw

out = Path(__file__).resolve().parent / "nexora-icon.png"
im = Image.new("RGB", (1024, 1024), "#0B1220")
d = ImageDraw.Draw(im)
d.rounded_rectangle((64, 64, 960, 960), radius=230, fill="#10243A")
for y in range(240, 790):
    t = (y - 240) / 550
    a, b = (53, 198, 176), (50, 118, 213)
    col = tuple(int(a[i] * (1 - t) + b[i] * t) for i in range(3))
    d.line((200, y, 824, y), fill=col)
d.polygon([(270, 290), (390, 290), (680, 660), (680, 290), (790, 290), (790, 740), (670, 740), (380, 370), (380, 740), (270, 740)], fill="#0B1220")
d.ellipse((740, 170, 825, 255), fill="#35C6B0")
im.save(out, "PNG", optimize=True)
print(out)
