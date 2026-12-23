"""Bundle the editor into one self-contained HTML file: dist/PDF-Editor.html"""
import pathlib, re

root = pathlib.Path(__file__).parent
html = (root / "index.html").read_text(encoding="utf-8")

def inline(match):
    js = (root / match.group(1)).read_text(encoding="utf-8")
    js = js.replace("</script", r"<\/script")   # keep the browser from ending the tag early
    return "<script>\n" + js + "\n</script>"

out, n = re.subn(r'<script src="(vendor/[^"]+)"></script>', inline, html)
assert n == 2, f"expected 2 vendor scripts, found {n}"

# pdf.js's worker and the OCR engine go in as text the page does not run; the editor starts them when needed.
def worker(match):
    return inline(match).replace("<script>", match.group(0).split("data-src")[0].rstrip() + ">", 1)
out, n = re.subn(r'<script type="text/plain" id="[A-Za-z]+" data-src="(vendor/[^"]+)"></script>', worker, out)
assert n == 5, f"expected 5 text-only vendor tags (pdf.js worker + 4 OCR files), found {n}"
dist = root / "dist"
dist.mkdir(exist_ok=True)
target = dist / "PDF-Editor.html"
target.write_text(out, encoding="utf-8", newline="\n")
print(f"{target}  {target.stat().st_size / 1e6:.2f} MB")

# The Mac app inserts the PDF just before </head>, so ship the editor pre-split
# there; the Mac side then only needs cat and base64, no text processing.
cut = out.index("</head>")
mac = root / "mac"
(mac / "editor-head.html").write_text(out[:cut], encoding="utf-8", newline="\n")
(mac / "editor-tail.html").write_text(out[cut:], encoding="utf-8", newline="\n")
print(f"{mac / 'editor-head.html'} + editor-tail.html")
