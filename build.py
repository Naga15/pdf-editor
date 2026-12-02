"""Bundle the editor into one self-contained HTML file: dist/PDF-Editor.html"""
import pathlib, re

root = pathlib.Path(__file__).parent
html = (root / "index.html").read_text(encoding="utf-8")

def inline(match):
    js = (root / match.group(1)).read_text(encoding="utf-8")
    js = js.replace("</script", r"<\/script")   # keep the browser from ending the tag early
    return "<script>\n" + js + "\n</script>"

out, n = re.subn(r'<script src="(vendor/[^"]+)"></script>', inline, html)
assert n == 3, f"expected 3 vendor scripts, found {n}"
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
