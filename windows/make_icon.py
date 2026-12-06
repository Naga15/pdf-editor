"""Draw the PDF Editor icon (design A, "Classic red") as windows/icon.ico and mac/icon.png.

Geometry is copied from icon-A-classic-red.svg (512x512 viewBox). The "PDF" text is drawn
into the pixels here, so the icon looks the same on machines without Arial. Needs Pillow.
"""
import pathlib
from PIL import Image, ImageDraw, ImageFont

K = 4                      # draw at 4x and scale down for smooth edges
S = 512 * K
def s(*v): return [round(x * K) for x in v]

# red rounded tile with a top-to-bottom gradient (#FF5A4D -> #E02E24)
grad = Image.new("RGBA", (1, S))
for y in range(S):
    t = y / (S - 1)
    grad.putpixel((0, y), tuple(round(a + (b - a) * t) for a, b in zip((0xFF, 0x5A, 0x4D), (0xE0, 0x2E, 0x24))) + (255,))
grad = grad.resize((S, S))
mask = Image.new("L", (S, S), 0)
ImageDraw.Draw(mask).rounded_rectangle(s(0, 0, 511, 511), radius=114 * K, fill=255)
im = Image.new("RGBA", (S, S), (0, 0, 0, 0))
im.paste(grad, (0, 0), mask)
d = ImageDraw.Draw(im)

# white page with folded top-right corner: M152 108 h150 l58 58 v238 (r16) H152 (r16) V124 (r16)
page = Image.new("L", (S, S), 0)
pd = ImageDraw.Draw(page)
pd.rounded_rectangle(s(136, 108, 360, 420), radius=16 * K, fill=255)
pd.polygon(s(302, 108 - 1, 361, 108 - 1, 361, 166), fill=0)          # cut the corner off
im.paste((255, 255, 255, 255), (0, 0), page)
d.polygon(s(302, 108, 360, 166, 302, 166), fill=(0xFB, 0xB8, 0xB2, 255))  # the fold

# text lines on the page
for x, y, w in ((176, 208, 112), (176, 244, 144), (176, 280, 96)):
    d.rounded_rectangle(s(x, y, x + w, y + 16), radius=8 * K, fill=(0xF0, 0xC4, 0xC1, 255))

# red "PDF" band
d.rounded_rectangle(s(168, 330, 344, 386), radius=12 * K, fill=(0xE0, 0x2E, 0x24, 255))
for name in ("ariblk.ttf", "arialbd.ttf"):
    try:
        font = ImageFont.truetype(name, 40 * K)
        break
    except OSError:
        font = None
font = font or ImageFont.load_default()
text, spacing = "PDF", 2 * K
widths = [d.textlength(ch, font=font) for ch in text]
x = 256 * K - (sum(widths) + spacing * (len(text) - 1)) / 2
for ch, w in zip(text, widths):
    d.text((x, 358 * K), ch, fill="white", font=font, anchor="lm")
    x += w + spacing

icon = im.resize((512, 512), Image.LANCZOS)
here = pathlib.Path(__file__).parent
icon.save(here / "icon.ico", sizes=[(16, 16), (24, 24), (32, 32), (48, 48), (64, 64), (128, 128), (256, 256)])
png = here.parent / "mac" / "icon.png"
png.parent.mkdir(exist_ok=True)
icon.save(png)
print(here / "icon.ico")
print(png)

# Page icon: Edge app windows take their taskbar/title-bar icon from the page, not the .exe,
# so embed the same icon in index.html between the markers.
import base64, io, re
links = []
for px in (32, 192):
    buf = io.BytesIO(); icon.resize((px, px), Image.LANCZOS).save(buf, "PNG", optimize=True)
    uri = "data:image/png;base64," + base64.b64encode(buf.getvalue()).decode()
    links.append(f'<link rel="icon" type="image/png" sizes="{px}x{px}" href="{uri}">')
links.append(f'<link rel="apple-touch-icon" href="{uri}">')
page = here.parent / "index.html"
html = page.read_text(encoding="utf-8")
block = "<!-- app-icon -->\n" + "\n".join(links) + "\n<!-- /app-icon -->"
if "<!-- app-icon -->" in html:
    html = re.sub(r"<!-- app-icon -->.*?<!-- /app-icon -->", lambda m: block, html, flags=re.S)
else:
    html = html.replace("<title>Local PDF Editor</title>", "<title>Local PDF Editor</title>\n" + block, 1)
page.write_text(html, encoding="utf-8")
print(page, "icon links updated")
