#!/bin/bash
# Removes what install-linux.sh added. Your PDFs are not touched.
set -euo pipefail
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -rf "$DATA/pdf-editor"
rm -f "$DATA/applications/local-pdf-editor.desktop" "$DATA/icons/hicolor/256x256/apps/local-pdf-editor.png"
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$DATA/applications" >/dev/null 2>&1 || true
rm -rf "${TMPDIR:-/tmp}/LocalPDFEditor-$(id -u)"
echo "PDF Editor removed."
