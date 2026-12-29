A free PDF editor that runs entirely on your own computer. Your files are never uploaded: the editor blocks every internet connection.

**New in 1.3**: **passwords**. Open PDFs that have a password (RC4 and AES, 40 to 256 bit), and files that only restrict printing or copying. Save with **Protect with a password** (AES-256), or save without it to remove a password. A password-protected PDF is never copied into the browser storage used by Restore.

**New in 1.2.2**: **About PDF Editor and updates** (in the **⋯** menu) shows the version and a **Check for updates** link that opens this page. The editor still never connects to anything by itself.

**Mac without the warning**: paste `curl -fsSL https://naga15.github.io/local-apps/install-mac.sh | bash` into Terminal to install all seven Local Apps, checked against their SHA-256 checksums. Or use the app in your browser at https://naga15.github.io/local-apps/pdf/.

**New in 1.2.1**: the **Find** and **Print** buttons show their names, like the other buttons (on narrow windows they shrink back to icons).

**New in 1.2**

- **Tabs.** Open several PDFs in one window, each in its own tab, as in a browser. Each tab keeps its own edits and undo history, and closing a tab with unsaved changes asks first. Combine several PDFs into one document with **Combine several PDFs** or **Add PDF**.
- **One window on Windows.** A PDF opened from File Explorer joins the editor window that is already open, as a new tab, with unsaved changes kept.
- **Unsaved work is kept for each tab,** so the start screen can restore every document after the window was closed.
- Fixed: the start screen no longer shows an empty "Unsaved work found" box.

**New in 1.1**

- **Get signatures from other people.** Add signature, initials, date and other fields for each person, in order. The file carries the request, with no account or server. A signing summary page is added when everyone has signed.
- **Scan to PDF.** Photos of documents are found, straightened and cleaned up, as clean pages.
- **Recognize text (OCR).** Scanned pages become searchable and copyable. The OCR engine runs on your computer.
- **Shrink & convert.** Shrink PDF, PDF to Word, PDF to Excel, PDF to text, and shrink or convert pictures.

| System | File |
|---|---|
| Windows 10 / 11 | **PDF-Editor.exe**: run it and choose Yes to install (no admin rights needed), or No to just use it once |
| Mac | **PDF-Editor-mac.zip**: unzip and drag PDF Editor into Applications |
| Ubuntu, Debian, Mint | **PDF-Editor-linux.deb**: `sudo apt install ./PDF-Editor-linux.deb` |
| Other Linux | **PDF-Editor-linux.tar.gz**: unpack, then `bash linux/install-linux.sh` |
| Any computer | **PDF-Editor.html**: double-click to open it in your browser, nothing to install |

The downloads are not code-signed. On Windows, if you see "Windows protected your PC", click **More info** > **Run anyway**. On a Mac, if it says it cannot check the app, open **System Settings > Privacy & Security** and click **Open Anyway**.

Every file was built by GitHub Actions from this release's source code. Check a file with `SHA256SUMS.txt`, or with `gh attestation verify <file> --repo Naga15/pdf-editor`.
