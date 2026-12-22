A free PDF editor that runs entirely on your own computer. Your files are never uploaded: the editor blocks every internet connection.

| System | File |
|---|---|
| Windows 10 / 11 | **PDF-Editor.exe**: run it and choose Yes to install (no admin rights needed), or No to just use it once |
| Mac | **PDF-Editor-mac.zip**: unzip and drag PDF Editor into Applications |
| Ubuntu, Debian, Mint | **PDF-Editor-linux.deb**: `sudo apt install ./PDF-Editor-linux.deb` |
| Other Linux | **PDF-Editor-linux.tar.gz**: unpack, then `bash linux/install-linux.sh` |
| Any computer | **PDF-Editor.html**: double-click to open it in your browser, nothing to install |

The downloads are not code-signed. On Windows, if you see "Windows protected your PC", click **More info** > **Run anyway**. On a Mac, if it says it cannot check the app, open **System Settings > Privacy & Security** and click **Open Anyway**.

Every file was built by GitHub Actions from this release's source code. Check a file with `SHA256SUMS.txt`, or with `gh attestation verify <file> --repo Naga15/pdf-editor`.
