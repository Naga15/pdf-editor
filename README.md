# Local PDF Editor

A PDF editor that runs entirely on your own computer, inside your web browser. Nothing is installed, and your files are never uploaded anywhere.

## How to get it

1. On this page, click the green **Code** button, then **Download ZIP**.
2. Unzip the downloaded file. Keep the whole folder together; the editor needs the `vendor` folder next to `index.html`.

## How to run it

**Windows:** double-click `index.html`. It opens in your browser (Edge or Chrome work best).

**Mac:** double-click `index.html`. It opens in Safari or Chrome. Chrome is recommended.

**Linux:** double-click `index.html`, or right-click it and choose to open it with Chrome, Chromium or Firefox.

No internet connection is needed once you have the folder.

## Windows app install (optional)

To make it a normal Windows app (Start Menu, Windows Search, "Open with", default PDF app), run this once from the folder:

```
powershell -ExecutionPolicy Bypass -File windows\install.ps1
```

Then choose it as the default in Settings > Apps > Default apps > PDF Editor. To remove it, use Settings > Apps > Installed apps, or run `windows\uninstall.ps1`.

## Mac app install (optional)

To make it a normal Mac app (Spotlight, Launchpad, "Open With" for PDFs), open Terminal in the unzipped folder and run once:

```
bash mac/install-mac.sh
```

It builds **PDF Editor.app** in your Applications folder (`~/Applications`). To make it the default for PDFs: right-click any PDF, choose **Get Info**, set **Open with** to **PDF Editor**, then click **Change All**. Google Chrome or Microsoft Edge is recommended; Safari works but saves edited files to Downloads. To remove it, drag `~/Applications/PDF Editor.app` to the Trash.

## How to use it

1. Click **Open PDF** (or drag a PDF onto the page).
2. Pick a tool from the second row:
   - **Edit text**: click existing text to change it.
   - **Add text**: click anywhere and type.
   - **Whiteout**: drag a box to cover something.
   - **Highlight**: drag over text.
   - **Draw**: freehand pen.
   - **Sign**: draw your signature and place it. It is remembered for next time.
   - **Image**: insert a picture.
   - **✓ / ✗**: place tick or cross marks.
3. Fillable form fields appear as blue boxes you can type into.
4. Each page has **Rotate**, **↑**, **↓** and **Delete** buttons. **Add PDF** merges another PDF onto the end.
5. Click **Save**. The edited copy is saved as a new file ending in `-edited.pdf`; your original is not changed.

Shortcuts: Ctrl+Z undo, Ctrl+Y redo, Ctrl+S save, Ctrl+O open, R / Shift+R rotate right / left, Delete removes the selected item, Esc goes back to Select. Tool keys: V select, E edit text, T add text, W whiteout, H highlight, D draw, S sign. On a Mac, use Cmd instead of Ctrl.

The moon / sun button at the top right switches between light and dark mode. Until you choose, it follows your computer's setting.

## Good to know

- **Edit text** covers the original words and types the replacement on top, so the font can look slightly different from the original.
- Scanned PDFs are pictures of pages and have no editable text. Use **Whiteout**, then **Add text**.
- Typed text supports English and Western European characters only.
- Password-protected PDFs cannot be edited.
- If you reorder, delete or merge pages in a PDF with fillable fields, the fields are saved as plain text and are no longer fillable.

## Credits

Built on [PDF.js](https://mozilla.github.io/pdf.js/) by Mozilla (Apache 2.0 licence) and [pdf-lib](https://pdf-lib.js.org/) by Andrew Dillon (MIT licence). Copies of both are in the `vendor` folder.
