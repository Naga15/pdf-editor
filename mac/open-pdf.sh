#!/bin/bash
# Opens the offline PDF editor, optionally with a PDF already loaded.
# Usage: open-pdf.sh [file.pdf]
# A web page cannot read a file from disk by path, so this writes a temporary
# copy of the editor with the PDF embedded and opens it in a browser window.
# Nothing is uploaded. Temporary copies are removed after 12 hours.
set -euo pipefail

RES="$(cd "$(dirname "$0")" && pwd)"
TMP="${TMPDIR:-/tmp}/LocalPDFEditor"
mkdir -p "$TMP"
find "$TMP" -name '*.html' -mmin +720 -delete 2>/dev/null || true

page="$TMP/$(date +%s)-$$-$RANDOM.html"
{
  cat "$RES/editor-head.html"
  if [ "$#" -ge 1 ] && [ -f "$1" ]; then
    js() { printf '"%s"' "$(printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' \
                                -e 's/</\\u003c/g' -e 's/>/\\u003e/g' -e 's/&/\\u0026/g')"; }
    printf '<script>window.__PDF_PRELOAD={name:%s,path:%s,b64:"' "$(js "$(basename "$1")")" "$(js "$1")"
    base64 < "$1" | tr -d '\r\n'
    printf '"};</script>\n'
  fi
  cat "$RES/editor-tail.html"
} > "$page"

[ -n "${PDF_EDITOR_DRY_RUN:-}" ] && { echo "$page"; exit 0; }

url="file://$page"
for app in "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "$HOME/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge" \
           "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
           "/Applications/Chromium.app/Contents/MacOS/Chromium"; do
  if [ -x "$app" ]; then
    nohup "$app" --app="$url" >/dev/null 2>&1 &
    exit 0
  fi
done
open "$page"   # default browser (Safari): works, but Save goes to Downloads
