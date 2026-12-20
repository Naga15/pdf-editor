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

## Linux app install (optional)

To add it to your applications menu and to "Open With" for PDFs, open a terminal in the unzipped folder and run once (no root needed):

```
bash linux/install-linux.sh
```

To make it the default for PDFs: `xdg-mime default local-pdf-editor.desktop application/pdf`. It opens in Google Chrome, Chromium, Edge or Brave if one is installed (including Snap and Flatpak versions), otherwise in your default browser; Firefox works but saves edited files to Downloads. To remove it, run `bash linux/uninstall-linux.sh`.

## How to use it

1. The start screen has **Open PDF**, **Combine several PDFs**, shortcuts straight to a task (edit text, sign, merge, annotate, pictures to PDF) and your **Recent files**. You can also drag a PDF onto the window.
2. The left panel shows every page, including what you have added to it. Click a thumbnail to jump to it, drag thumbnails to reorder pages, Ctrl+click or Shift+click to pick several, and right-click for page actions, including **Print this page**. **Organize** opens a big grid of the pages for reordering, rotating, duplicating, extracting and deleting, with each merged file shown in its own colour.
3. Pick a tool from the second row. The bar underneath shows that tool's settings:
   - **Select**: click anything you added to move it, resize it from the corner, or right-click it to duplicate, copy, delete or change its stacking order. Drag across the page's own text to select it: Ctrl+C copies it, and right-clicking the selection can highlight, underline or strike it through. Ctrl+A selects all the text on the page.
   - **Edit text**: click existing text to change it.
   - **Add text**: click anywhere and type. Choose the font, size, bold, italic and colour in the bar underneath.
   - **Whiteout**: drag a box to cover something with the paper colour. It only covers; see **Redact** below.
   - **Highlight**: drag across text. **Style** in the bar switches to **Underline** or **Strike-through**. The mark snaps to the lines of text, as in Adobe.
   - **Comment**: click to drop a sticky note. It is saved as a real PDF comment, so Adobe, Foxit, Edge and Chrome list it with their comments.
   - **Draw**: freehand pen.
   - **Shapes**: rectangle, ellipse, line or arrow, with colour, line width and optional fill. Hold Shift for a square, a circle or straight 45° lines.
   - **Sign**: draw, type or upload your signature, pick the ink colour, and place it. It can be remembered for next time.
   - **Image**: insert a picture.
   - **Stamp**: APPROVED, DRAFT, CONFIDENTIAL, PAID, today's date or your own text. **Type** in the bar switches to tick and cross marks.
   - **All tools**: every tool on one page, with a search box.
   - **Rotate left / right** (right end of the row): turns the page you are looking at, the pages picked in the panel, or every page with **All pages** ticked.
4. Fillable form fields appear as blue boxes you can type into.
5. The magnifier (Ctrl+F) opens the right-hand panel:
   - **Search** lists every match by page, with **Match case** and **Whole word**.
   - **Comments** lists your comments and any already in the PDF.
   - **Bookmarks** shows the PDF's outline.
6. More tools are in **All tools** and the **⋯** menu:
   - **Redact** removes content for good. Drag over what must go. When you save, each page with a redaction is saved as a picture of the page with those areas blacked out. Nothing under the black boxes survives, but text on those pages can no longer be selected or searched.
   - **Watermark** puts text across one page or every page, diagonal or flat, at the colour and opacity you choose.
   - **Header, footer & page numbers** adds numbers or your own text to every page. Your text can include {page}, {pages}, {date} and {file}.
   - **Crop pages** trims margins. The shaded part is cut off when you save.
   - **Split PDF** saves parts every few pages or by ranges such as `1-3; 4-6`.
   - **Extract pages** saves chosen pages as a new PDF.
   - **Save pages as pictures** exports PNG or JPEG files at 96, 150 or 300 dpi.
   - **Pictures to PDF** turns photos or scans into a PDF, one per A4 page.
   - **Close document** goes back to the start screen.

   Several files go into a folder you choose.
7. Click **Save**. Choose the file name, all pages, the current page or a range. You can also choose to flatten form fields or remove the document properties (title, author and hidden metadata). The edited copy is always a new file; your original is not changed. The dot next to the file name turns orange while there are unsaved changes. **Print** (Ctrl+P) prints exactly what Save would produce.

Shortcuts:

| Keys | Action |
|---|---|
| Ctrl+S / Ctrl+P / Ctrl+O | Save / Print / Open |
| Ctrl+Z, Ctrl+Y | Undo, redo |
| Ctrl+F | Search panel |
| Ctrl+C, Ctrl+V, Ctrl+D | Copy, paste, duplicate the selected item (Ctrl+C also copies selected text) |
| Ctrl+A | Select all the text on the page |
| Arrow keys (Shift = bigger steps) | Nudge the selected item |
| Delete | Remove the selected item, or the pages picked in the panel |
| Ctrl+ = / Ctrl+ − / Ctrl+0, Ctrl+mouse wheel | Zoom in / out / fit width |
| Page Up / Page Down, Home / End | Previous / next page, first / last page |
| R / Shift+R | Rotate right / left |
| V E T H U K N D G W S | Select, Edit text, Add text, Highlight, Underline, Strike-through, Comment, Draw, Shapes, Whiteout, Sign |
| Esc | Close a panel or view, back to Select |
| ? | List of all shortcuts (also in the ⋯ menu) |

On a Mac, use Cmd (⌘) instead of Ctrl; the app shows ⌘ in its labels.

The moon / sun button at the top right switches between light and dark mode. Until you choose, it follows your computer's setting.

## Good to know

- **Edit text** covers the original words and types the replacement on top, so the font can look slightly different from the original.
- Scanned PDFs are pictures of pages and have no editable text. Use **Whiteout**, then **Add text**. Find, and the snapping of highlights to lines, also need real text.
- **Whiteout** and **Edit text** cover the old words rather than deleting them, so the old words can still be found or copied from the saved file. To remove private information, use **Redact**.
- **Closing with unsaved changes.** Close document or opening another PDF asks whether to save first. Closing the window shows the browser's own "Leave?" warning, whose wording a web page cannot change. If you choose Leave anyway, nothing is lost: while there are unsaved changes, a copy of your work is kept in this browser's storage on this computer, and the start screen offers to **Restore** it next time. That copy is deleted when you save, close the document or choose **Discard**. If you would rather not see the browser's warning at all, untick **⋯ → Warn before closing with unsaved changes**; your work is still kept for **Restore**.
- **Recent files** stores only each file's name, page count and a pointer to it, in this browser's own storage on this computer. To reopen a file, the browser asks your permission. Files opened by double-clicking a PDF in Windows are not listed. **Clear list** empties it.
- Typed text supports English and Western European characters only.
- Password-protected PDFs cannot be edited, and this editor cannot add a password.
- If you reorder, delete or merge pages in a PDF with fillable fields, the fields are saved as plain text and are no longer fillable.

## Credits

Built on [PDF.js](https://mozilla.github.io/pdf.js/) by Mozilla (Apache 2.0 licence) and [pdf-lib](https://pdf-lib.js.org/) by Andrew Dillon (MIT licence). Copies of both are in the `vendor` folder. Some toolbar icons are drawn after [Lucide](https://lucide.dev/) (ISC licence).
