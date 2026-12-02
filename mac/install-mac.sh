#!/bin/bash
# Builds "PDF Editor.app" on this Mac and installs it to ~/Applications.
# It then appears in Spotlight, Launchpad and Finder's "Open With" menu for PDFs.
# Run in Terminal from the downloaded folder:   bash mac/install-mac.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
APP="$HOME/Applications/PDF Editor.app"
mkdir -p "$HOME/Applications"
rm -rf "$APP"

# 1. Build the app from the AppleScript launcher (osacompile ships with macOS).
osacompile -o "$APP" "$HERE/main.applescript"

RES="$APP/Contents/Resources"
cp "$HERE/editor-head.html" "$HERE/editor-tail.html" "$HERE/open-pdf.sh" "$RES/"
chmod +x "$RES/open-pdf.sh"

# 2. App icon: turn icon.png into the app's .icns.
ICONSET="$(mktemp -d)/applet.iconset"
mkdir -p "$ICONSET"
for s in 16 32 128 256; do
  sips -z $s $s "$HERE/icon.png" --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s * 2)) $((s * 2)) "$HERE/icon.png" --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$RES/applet.icns"

# 3. Tell macOS this app opens PDFs and give it its own identity.
PL="$APP/Contents/Info.plist"
PB=/usr/libexec/PlistBuddy
$PB -c "Delete :CFBundleIdentifier" "$PL" 2>/dev/null || true
$PB -c "Add :CFBundleIdentifier string local.pdfeditor" "$PL"
$PB -c "Set :CFBundleName PDF Editor" "$PL" 2>/dev/null || $PB -c "Add :CFBundleName string PDF Editor" "$PL"
$PB -c "Delete :CFBundleDocumentTypes" "$PL" 2>/dev/null || true
$PB -c "Add :CFBundleDocumentTypes array" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0 dict" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0:CFBundleTypeName string PDF Document" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0:CFBundleTypeRole string Editor" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0:LSHandlerRank string Alternate" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0:LSItemContentTypes array" "$PL"
$PB -c "Add :CFBundleDocumentTypes:0:LSItemContentTypes:0 string com.adobe.pdf" "$PL"

# 4. Editing Info.plist breaks the applet's signature; re-sign it locally
#    (required on Apple Silicon) and register it with Launch Services.
codesign --force --deep --sign - "$APP" 2>/dev/null
xattr -cr "$APP" 2>/dev/null || true
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP"
touch "$APP"

echo
echo "Installed: $APP"
echo "Open it from Spotlight (Cmd+Space, type PDF Editor) or Launchpad."
echo "To make it the default for PDFs: right-click any PDF > Get Info > Open with: PDF Editor > Change All."
echo "Google Chrome or Microsoft Edge is recommended; Safari works but saves edited files to Downloads."
