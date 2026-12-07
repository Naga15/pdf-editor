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

1. Click **Open** (or drag a PDF onto the window).
2. The left panel shows every page. Click a thumbnail to jump to it, drag thumbnails to reorder pages, Ctrl+click or Shift+click to pick several, and right-click for page actions. The panel button at the far left of the top row hides it.
3. Pick a tool from the second row:
   - **Select**: click anything you added to move it, resize it from the corner, or right-click it to duplicate, copy, delete or change its stacking order.
   - **Rotate left / right**: turns the page you are looking at, the pages picked in the panel, or every page with **all pages** ticked.
   - **Edit text**: click existing text to change it.
   - **Add text**: click anywhere and type. Choose the font, size, bold, italic and colour in the bar underneath.
   - **Highlight**, **Underline**, **Strike-through**: drag across text. The mark snaps to the lines of text, as in Adobe.
   - **Note**: click to drop a comment. It is saved as a real PDF comment, so Adobe, Foxit, Edge and Chrome list it with their comments.
   - **Draw**: freehand pen.
   - **Shapes**: rectangle, ellipse, line or arrow, with colour, line width and optional fill. Hold Shift for a square, a circle or straight 45° lines.
   - **Whiteout**: drag a box to cover something.
   - **Sign**: draw your signature and place it. It is remembered for next time.
   - **Image**: insert a picture.
   - **Stamp**: APPROVED, DRAFT, CONFIDENTIAL, PAID, today's date, your own text and more.
   - **✓ / ✗**: place tick or cross marks.
4. Fillable form fields appear as blue boxes you can type into.
5. Page tools are in the panel under the thumbnails, on each page's header, and in the **⋯** menu: rotate, move up or down, duplicate, insert a blank page, delete, save some pages as a new PDF, and add page numbers. **Add PDF** merges another PDF onto the end.
6. **Find** (the magnifier, or Ctrl+F) highlights every match; Enter goes to the next one.
7. Click **Save**. The edited copy is saved as a new file ending in `-edited.pdf`; your original is not changed. The dot next to the file name turns orange while there are unsaved changes. **Print** (Ctrl+P) prints exactly what Save would produce.

Shortcuts:

| Keys | Action |
|---|---|
| Ctrl+S / Ctrl+P / Ctrl+O | Save / Print / Open |
| Ctrl+Z, Ctrl+Y | Undo, redo |
| Ctrl+F | Find text |
| Ctrl+C, Ctrl+V, Ctrl+D | Copy, paste, duplicate the selected item |
| Arrow keys (Shift = bigger steps) | Nudge the selected item |
| Delete | Remove the selected item, or the pages picked in the panel |
| Ctrl+ = / Ctrl+ − / Ctrl+0, Ctrl+mouse wheel | Zoom in / out / fit width |
| Page Up / Page Down | Previous / next page |
| R / Shift+R | Rotate right / left |
| V E T H U K N D G W S | Select, Edit text, Add text, Highlight, Underline, Strike-through, Note, Draw, Shapes, Whiteout, Sign |
| Esc | Back to Select |

On a Mac, use Cmd instead of Ctrl.

The moon / sun button at the top right switches between light and dark mode. Until you choose, it follows your computer's setting.

## Good to know

- **Edit text** covers the original words and types the replacement on top, so the font can look slightly different from the original.
- Scanned PDFs are pictures of pages and have no editable text. Use **Whiteout**, then **Add text**. Find, and the snapping of highlights to lines, also need real text.
- **Whiteout** and **Edit text** cover the old words rather than deleting them, so the old words can still be found or copied from the saved file. Do not rely on whiteout to hide private information.
- Typed text supports English and Western European characters only.
- Password-protected PDFs cannot be edited.
- If you reorder, delete or merge pages in a PDF with fillable fields, the fields are saved as plain text and are no longer fillable.

## Credits

Built on [PDF.js](https://mozilla.github.io/pdf.js/) by Mozilla (Apache 2.0 licence) and [pdf-lib](https://pdf-lib.js.org/) by Andrew Dillon (MIT licence). Copies of both are in the `vendor` folder. Some toolbar icons are drawn after [Lucide](https://lucide.dev/) (ISC licence).
