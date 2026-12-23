#!/bin/bash
# Builds dist/pdf-editor_<version>_all.deb for Debian, Ubuntu, Mint and other dpkg-based systems.
# Run on Linux after `python3 build.py`:   bash linux/build-deb.sh [version]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; ROOT="$HERE/.."
VER="${1:-1.2.1}"
STAGE="$(mktemp -d)/pdf-editor_${VER}_all"
SHARE="$STAGE/usr/share"
mkdir -p "$STAGE/DEBIAN" "$STAGE/usr/bin" "$SHARE/pdf-editor" "$SHARE/applications" "$SHARE/icons/hicolor/256x256/apps" "$SHARE/doc/pdf-editor"

install -m 644 "$ROOT/mac/editor-head.html" "$ROOT/mac/editor-tail.html" "$SHARE/pdf-editor/"
install -m 755 "$HERE/open-pdf.sh" "$SHARE/pdf-editor/open-pdf.sh"
ln -s ../share/pdf-editor/open-pdf.sh "$STAGE/usr/bin/pdf-editor"
install -m 644 "$ROOT/mac/icon.png" "$SHARE/icons/hicolor/256x256/apps/local-pdf-editor.png"
install -m 644 "$ROOT/LICENSE" "$SHARE/doc/pdf-editor/copyright"
cat > "$SHARE/applications/local-pdf-editor.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=PDF Editor
GenericName=PDF Editor
Comment=Edit, sign and combine PDFs offline. Files never leave this computer.
Exec=/usr/bin/pdf-editor %f
Icon=local-pdf-editor
Terminal=false
Categories=Office;Viewer;
MimeType=application/pdf;
StartupNotify=false
DESK
cat > "$STAGE/DEBIAN/control" <<CTRL
Package: pdf-editor
Version: $VER
Section: text
Priority: optional
Architecture: all
Maintainer: Naga15 <15844219+Naga15@users.noreply.github.com>
Homepage: https://github.com/Naga15/pdf-editor
Recommends: chromium | chromium-browser | google-chrome-stable | microsoft-edge-stable | firefox
Description: Offline PDF editor that never uploads your files
 Edit text, highlight, sign, fill forms, redact, merge, split and reorder
 PDF pages. Runs entirely on this computer inside a browser window, and the
 page itself blocks every internet connection.
CTRL
mkdir -p "$ROOT/dist"
dpkg-deb --build --root-owner-group "$STAGE" "$ROOT/dist/pdf-editor_${VER}_all.deb" >/dev/null
echo "$ROOT/dist/pdf-editor_${VER}_all.deb"
