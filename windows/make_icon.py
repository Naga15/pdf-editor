"""Draw the PDF Editor icon (windows/icon.ico). Needs Pillow."""
import pathlib
from PIL import Image, ImageDraw, ImageFont

S = 256
im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(im)

# page with a folded corner
fold = 58
page = [(44, 14), (S - 44 - fold, 14), (S - 44, 14 + fold), (S - 44, S - 14), (44, S - 14)]
d.polygon(page, fill=(255, 255, 255, 255), outline=(150, 158, 172, 255))
d.polygon([(S - 44 - fold, 14), (S - 44 - fold, 14 + fold), (S - 44, 14 + fold)], fill=(214, 220, 230, 255))

# red "PDF" band
d.rounded_rectangle([20, 118, S - 64, 182], radius=10, fill=(214, 48, 49, 255))
try:
    font = ImageFont.truetype("arialbd.ttf", 50)
except OSError:
    font = ImageFont.load_default()
d.text(((20 + S - 64) / 2, 150), "PDF", fill="white", font=font, anchor="mm")

# blue pencil across the bottom-right corner
d.line([(150, 236), (232, 154)], fill=(36, 87, 214, 255), width=26)
d.polygon([(137, 249), (143, 223), (163, 243)], fill=(40, 40, 40, 255))

out = pathlib.Path(__file__).with_name("icon.ico")
im.save(out, sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
print(out)

# 512px PNG for the Mac app icon (mac/install-mac.sh turns it into .icns).
png = pathlib.Path(__file__).parent.parent / "mac" / "icon.png"
png.parent.mkdir(exist_ok=True)
im.resize((512, 512), Image.LANCZOS).save(png)
print(png)
