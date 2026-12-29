# PDF Editor

**A free PDF editor that runs entirely on your own computer. Your files are never uploaded, stored or seen by anyone.**

**Try it in your browser, nothing to install:** [PDF Editor](https://naga15.github.io/local-apps/pdf/). It loads once and then works offline; files still stay on your computer.  
It is also part of **[Local Apps](https://naga15.github.io/local-apps/)**, seven free offline apps in one download.

![PDF Editor with an invoice open](screenshots/pdf.png)

Edit text, highlight, comment, draw, add images, fill forms, sign, stamp, redact, add watermarks and page numbers, crop, merge, split, reorder and rotate pages, and save pages as pictures. It works offline, on Windows, Mac and Linux.

## Your files stay on your computer

- **Nothing is uploaded.** The editor is one web page that runs inside a browser window on your computer. There is no server, no account and no sign-in.
- **No tracking.** No analytics, no ads, no cookies, no telemetry. It never "phones home", not even to check for updates.
- **Blocked by design, not just by promise.** The page carries a strict [Content-Security-Policy](https://developer.mozilla.org/docs/Web/HTTP/CSP) that tells the browser to refuse every connection to the internet. Even a bug could not send your files anywhere. (It does allow the built-in text recognition engine to run as WebAssembly; that permission is about running code inside the page, not about connecting anywhere.) You can check this yourself: turn off Wi-Fi and everything still works, or read the first lines of `index.html`.
- **Text recognition runs here too.** The OCR engine (Tesseract) and its English data are inside the app, which is why the download is about 10 MB. Photos and scans are read on your computer.
- **Free, for everyone.** It costs nothing and has no paid version. The code is open under the [MIT licence](LICENSE), so anyone can read it, check it and build it themselves.
- **Downloads are built in public.** Each file on the [Releases page](https://github.com/Naga15/pdf-editor/releases) is built by GitHub from the code in this repository, with a published build record (attestation) and SHA-256 checksums, so you can confirm it matches the source.

The only things it remembers are on your own computer, in the browser's own storage: your light/dark choice, a signature if you ask it to keep one, your Recent files list (names and a link to each file, never the PDF itself), and a copy of unsaved work so you can restore it after closing the window by mistake.

## Download

| System | Download | How to install |
|---|---|---|
| **Windows 10 / 11** | [PDF-Editor.exe](https://github.com/Naga15/pdf-editor/releases/latest/download/PDF-Editor.exe) | Run it and choose **Yes** to install, or **No** to just use it once. No admin rights needed. |
| **Mac** (macOS 12 or later) | [PDF-Editor-mac.zip](https://github.com/Naga15/pdf-editor/releases/latest/download/PDF-Editor-mac.zip) | Unzip, then drag **PDF Editor** into **Applications**. |
| **Linux** (Ubuntu, Debian, Mint) | [PDF-Editor-linux.deb](https://github.com/Naga15/pdf-editor/releases/latest/download/PDF-Editor-linux.deb) | `sudo apt install ./PDF-Editor-linux.deb` |
| **Linux** (any other) | [PDF-Editor-linux.tar.gz](https://github.com/Naga15/pdf-editor/releases/latest/download/PDF-Editor-linux.tar.gz) | Unpack, then `bash linux/install-linux.sh` (no root needed). |
| **Any computer** | [PDF-Editor.html](https://github.com/Naga15/pdf-editor/releases/latest/download/PDF-Editor.html) | Nothing to install: double-click it to open it in your browser. |

The apps open the editor in Chrome, Edge, Brave or Chromium if you have one, which lets **Save** ask where to put the file. Firefox and Safari work too, but save edited files to your Downloads folder.

**First run on Windows:** the downloads are not code-signed (a certificate costs money every year), so Windows may show "Windows protected your PC". Click **More info**, then **Run anyway**. To remove it later: Settings > Apps > Installed apps > PDF Editor > Uninstall.

**First run on a Mac:** macOS may say it cannot check the app for malicious software. Open **System Settings > Privacy & Security**, scroll down and click **Open Anyway**. To make it your PDF app: right-click any PDF > **Get Info** > **Open with: PDF Editor** > **Change All**. To remove it, drag it to the Bin.

**Linux:** it appears in your applications menu and in **Open With** for PDFs. To make it the default: `xdg-mime default local-pdf-editor.desktop application/pdf`. To remove it: `sudo apt remove pdf-editor`, or `bash linux/uninstall-linux.sh` for the tar.gz install.

**Check a download (optional):** compare its SHA-256 with `SHA256SUMS.txt` on the release, or verify where it was built with the GitHub CLI: `gh attestation verify PDF-Editor.exe --repo Naga15/pdf-editor`.

## Run it from the source code

Download this repository (green **Code** button > **Download ZIP**), unzip it, and double-click `index.html`. Keep the `vendor` folder next to it. Everything works that way except text recognition, which needs the built file. To build the downloads yourself: `python build.py` makes `dist/PDF-Editor.html`; `windows/build-exe.ps1` makes the Windows program; `mac/install-mac.sh` and `linux/install-linux.sh` install from the folder.

## How to use it

1. The start screen has **Open PDF**, **Combine several PDFs**, shortcuts straight to a task (edit text, sign, get signatures, merge, annotate, scan to PDF) and your **Recent files**. You can also drag a PDF onto the window.
   **Tabs:** each PDF you open gets a tab of its own at the top of the window, as in a browser, so several can be open at once. Click a tab to switch, **×** to close it (it asks first if there are unsaved changes), **+** for a new tab, and Ctrl+Page Up / Page Down to step through them. To put several PDFs into one document instead, use **Combine several PDFs** or **Add PDF**, or drop them onto **Organize**. On Windows, a PDF opened from File Explorer joins the editor window that is already open: the new window takes over its tabs, unsaved changes included, and the old one closes.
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
   - **Passwords**: to protect a PDF, turn on **Protect with a password** when you save (or use **All tools → Password protect**). To remove a password, open the PDF with it, then save with that switch turned off.
   - **Watermark** puts text across one page or every page, diagonal or flat, at the colour and opacity you choose.
   - **Header, footer & page numbers** adds numbers or your own text to every page. Your text can include {page}, {pages}, {date} and {file}.
   - **Crop pages** trims margins. The shaded part is cut off when you save.
   - **Split PDF** saves parts every few pages or by ranges such as `1-3; 4-6`.
   - **Extract pages** saves chosen pages as a new PDF.
   - **Save pages as pictures** exports PNG or JPEG files at 96, 150 or 300 dpi.
   - **Pictures to PDF** turns photos or scans into a PDF, one per A4 page.
   - **Close document** goes back to the start screen.

   Several files go into a folder you choose.
7. **Get signatures from other people** (start screen, or **All tools → Request signatures**). There is no account and no server: the file itself carries the request.
   - Under **Signers…**, list who needs to sign, optionally with their email, and whether they must sign in order.
   - Pick a person and a field type (**Signature**, **Initials**, **Date**, **Name**, **Text** or **Checkbox**), then click where it goes. Each person's fields have their own colour.
   - **Send for signing** saves a copy that carries the fields, so other PDF readers can also fill them. You send that file yourself, by email or chat.
   - When someone opens the file in PDF Editor, a yellow bar shows whose turn it is and takes them through their fields: the date and their name fill in with one click. **Finish and save** asks them to agree to sign electronically, then saves a new copy with their part drawn into the page for good, ready to pass to the next person. **Write email** opens your email program addressed to the next signer; you attach the file.
   - When the last person signs, a **Signing summary** page is added at the end: who signed, when, and a fingerprint (SHA-256) of the exact copy each person received. **History** in the bar shows the same.
   - This records who said they signed and when. Nobody checks the signers' identities, so for contracts where proof of identity matters, use a service that verifies it.
8. **Scan to PDF** (start screen, or **All tools**) turns photos of documents into clean pages. For each photo it finds the edges of the paper (drag the corners to adjust, or use the whole photo), straightens it, and applies a look: **Original**, **Clean** (white paper, dark ink), **Grey** or **Black & white**. Pick the paper size, and leave **Recognize text** ticked so the PDF can be searched.
9. **Recognize text (OCR)** (**All tools**) reads the words on scanned pages so you can search, select and copy them, here and in other PDF readers. The page looks the same: the text is added invisibly over each word. It runs on your computer, takes a few seconds a page, and reads English. Turn sideways pages upright first.
10. **Shrink & convert** (**All tools**):
    - **Shrink PDF** makes a smaller copy by recompressing the pictures inside it (Good quality, Small or Smallest). Text and drawings stay sharp and selectable. It tells you the size before and after.
    - **PDF to Word** saves the text as an editable .docx, with headings, joined-up paragraphs and tables as Word tables. The page layout, pictures and fonts are not kept.
    - **PDF to Excel** puts text in rows and columns, one sheet per page, with numbers stored as numbers. **PDF to text** saves just the words.
    - **Shrink or convert pictures** resizes and recompresses JPG, PNG and WebP files, no PDF needed. The copies leave out the location and camera details stored in photos.
    - For a scan, use **Recognize text** first so there is text to convert.
11. Click **Save**. Choose the file name, all pages, the current page or a range. You can also choose to flatten form fields or remove the document properties (title, author and hidden metadata). The edited copy is always a new file; your original is not changed. The dot next to the file name turns orange while there are unsaved changes. **Print** (Ctrl+P) prints exactly what Save would produce.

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
- Scanned PDFs are pictures of pages. **Recognize text (OCR)** makes them searchable and copyable; the editor points this out when you open one. The words still cannot be edited in place: use **Whiteout**, then **Add text**.
- **Whiteout** and **Edit text** cover the old words rather than deleting them, so the old words can still be found or copied from the saved file. To remove private information, use **Redact**.
- **Closing with unsaved changes.** Closing a tab with unsaved changes asks whether to save first. Closing the window shows the browser's own "Leave?" warning, whose wording a web page cannot change. If you choose Leave anyway, nothing is lost: while there are unsaved changes, a copy of your work is kept in this browser's storage on this computer, and the start screen offers to **Restore** it next time. Each tab is kept separately. That copy is deleted when you save, close the tab or choose **Discard**. If you would rather not see the browser's warning at all, untick **⋯ → Warn before closing with unsaved changes**; your work is still kept for **Restore**.
- **Recent files** stores only each file's name, page count and a pointer to it, in this browser's own storage on this computer. To reopen a file, the browser asks your permission. Files opened by double-clicking a PDF in Windows are not listed. **Clear list** empties it.
- Typed text supports English and Western European characters only.
- **Passwords.** PDFs with a password open after you type it. Files that only restrict printing or copying, with no password to open them, open normally. The password and the unlocked file stay in memory: while a password-protected PDF is open, no copy of it goes into the browser storage used by **Restore**. Saving with a password uses AES-256 encryption, the current PDF standard (tested with the PDF readers in Chrome, Edge and Firefox, and with qpdf). There is no way to recover a lost password, here or anywhere else.
- If you reorder, delete or merge pages in a PDF with fillable fields, the fields are saved as plain text and are no longer fillable.

## Disclaimer

PDF Editor is free software, provided "as is", without warranty of any kind (see the [licence](LICENSE)). Check important documents after saving, and keep your originals: the editor always saves a new copy and never changes the file you opened. Before sharing a redacted document, open the saved copy and confirm the redacted parts are gone.

## Credits

Built on [PDF.js](https://mozilla.github.io/pdf.js/) by Mozilla (Apache 2.0 licence) and [pdf-lib](https://pdf-lib.js.org/) by Andrew Dillon (MIT licence). Text recognition uses [Tesseract OCR](https://github.com/tesseract-ocr/tesseract) (Google and contributors, Apache 2.0) through [Tesseract.js](https://github.com/naptha/tesseract.js) by Project Naptha (Apache 2.0), with Google's English trained data. Copies of all of them are in the `vendor` folder, with their licences in [vendor/THIRD-PARTY-LICENSES.md](vendor/THIRD-PARTY-LICENSES.md). Some toolbar icons are drawn after [Lucide](https://lucide.dev/) (ISC licence).

## Licence

[MIT](LICENSE). Free to use, change and share.
