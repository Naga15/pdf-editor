#!/bin/bash
# Installs PDF Editor for this user: an entry in the applications menu and in "Open With" for PDFs.
# Nothing needs root. Run from the downloaded folder:   bash linux/install-linux.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$HERE/../mac"   # the single-file editor, pre-split, shared with the Mac app
DATA="${XDG_DATA_HOME:-$HOME/.local/share}"
DEST="$DATA/pdf-editor"
APPS="$DATA/applications"

mkdir -p "$DEST" "$APPS" "$DATA/icons/hicolor/256x256/apps"
cp "$SRC/editor-head.html" "$SRC/editor-tail.html" "$HERE/open-pdf.sh" "$DEST/"
chmod +x "$DEST/open-pdf.sh"
cp "$SRC/icon.png" "$DATA/icons/hicolor/256x256/apps/local-pdf-editor.png"

cat > "$APPS/local-pdf-editor.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=PDF Editor
GenericName=PDF Editor
Comment=Edit, sign and combine PDFs offline. Files never leave this computer.
Exec="$DEST/open-pdf.sh" %f
Icon=local-pdf-editor
Terminal=false
Categories=Office;Viewer;
MimeType=application/pdf;
StartupNotify=false
EOF

command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APPS" >/dev/null 2>&1 || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$DATA/icons/hicolor" >/dev/null 2>&1 || true

echo
echo "Installed PDF Editor for $(whoami)."
echo "Open it from your applications menu, or right-click a PDF > Open With > PDF Editor."
echo "To make it the default for PDFs:  xdg-mime default local-pdf-editor.desktop application/pdf"
echo "Google Chrome, Chromium, Edge or Brave is recommended; Firefox works but saves edited files to Downloads."
echo "To remove it:  bash linux/uninstall-linux.sh"
