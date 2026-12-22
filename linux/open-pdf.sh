#!/bin/bash
# Opens the offline PDF editor, optionally with a PDF already loaded.
# Usage: open-pdf.sh [file.pdf]
# A web page cannot read a file from disk by path, so this writes a temporary
# copy of the editor with the PDF embedded and opens it in a browser window.
# Nothing is uploaded. Temporary copies are removed after 12 hours.
set -euo pipefail

RES="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"   # follows the /usr/bin/pdf-editor link of the .deb

# Pick a browser. Chromium-based browsers open it as an app window, which gives the best Save.
browser=""
for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge microsoft-edge-stable brave-browser vivaldi; do
  if command -v "$b" >/dev/null 2>&1; then browser="$(command -v "$b")"; break; fi
done
flatpak_id=""
if [ -z "$browser" ] && command -v flatpak >/dev/null 2>&1; then
  for id in com.google.Chrome org.chromium.Chromium com.microsoft.Edge com.brave.Browser; do
    if flatpak info "$id" >/dev/null 2>&1; then flatpak_id="$id"; break; fi
  done
fi

# Snap and Flatpak browsers cannot see /tmp or hidden folders, so use a folder they can read.
TMP="${TMPDIR:-/tmp}/LocalPDFEditor-$(id -u)"
case "$(readlink -f "$browser" 2>/dev/null || true)" in
  /snap/*) TMP="$HOME/snap/$(basename "$(readlink -f "$browser")")/common/LocalPDFEditor" ;;
esac
[ -n "$flatpak_id" ] && TMP="$HOME/.var/app/$flatpak_id/cache/LocalPDFEditor"
mkdir -p "$TMP"
chmod 700 "$TMP"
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
if [ -n "$browser" ]; then
  nohup "$browser" --app="$url" >/dev/null 2>&1 &
elif [ -n "$flatpak_id" ]; then
  nohup flatpak run "$flatpak_id" --app="$url" >/dev/null 2>&1 &
else
  xdg-open "$page" >/dev/null 2>&1 &   # default browser (Firefox): works, but Save goes to Downloads
fi
