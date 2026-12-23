# Third-party code in PDF Editor

PDF Editor bundles the following libraries, in this folder and inside the built files
(`dist/PDF-Editor.html`, `PDF-Editor.exe`, the Mac app and the Linux packages).

## PDF.js 3.11.174

`pdf.min.js`, `pdf.worker.min.js`. Copyright 2023 Mozilla Foundation.
Licensed under the Apache License, Version 2.0: https://www.apache.org/licenses/LICENSE-2.0
The full licence notice is at the top of each file. Source: https://github.com/mozilla/pdf.js

## pdf-lib 1.17.1

`pdf-lib.min.js`. Source: https://github.com/Hopding/pdf-lib

    MIT License

    Copyright (c) 2019 Andrew Dillon

    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction, including without limitation the rights
    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
    copies of the Software, and to permit persons to whom the Software is
    furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all
    copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
    SOFTWARE.

pdf-lib itself includes tslib (Copyright Microsoft Corporation, Apache License 2.0) and pako
(MIT); their notices are kept inside `pdf-lib.min.js`.

## Tesseract.js 5.1.1 and Tesseract OCR (text recognition)

`ocr/tesseract.min.js`, `ocr/tesseract-worker.min.js`: Tesseract.js, Copyright Project Naptha and contributors.
`ocr/tesseract-core-simd-lstm.wasm.js`: Tesseract.js-core 5.1.1, a WebAssembly build of Tesseract OCR
(Copyright Google and the Tesseract contributors) and Leptonica (Copyright Dan Bloomberg and contributors).
Licensed under the Apache License, Version 2.0: https://www.apache.org/licenses/LICENSE-2.0
Leptonica is under a BSD-2-Clause-style licence: http://leptonica.org/about-the-license.html
Sources: https://github.com/naptha/tesseract.js, https://github.com/naptha/tesseract.js-core, https://github.com/tesseract-ocr/tesseract

`ocr/eng-data.js`: the English trained model (tessdata `eng.traineddata`, 4.0.0 best_int, gzip, stored as base64),
Copyright Google, Apache License 2.0. Packaged by @tesseract.js-data/eng (MIT). Source: https://github.com/tesseract-ocr/tessdata

The Tesseract.js worker bundles buffer (MIT, Feross Aboukhadijeh), ieee754 (BSD-3-Clause, Feross Aboukhadijeh),
regenerator-runtime (MIT, Facebook) and zlib.js (MIT, imaya); their notices are kept inside the file.
The only change made: the trailing source-map comment was removed from the two .min.js files.

## Lucide icons

Some toolbar icons are redrawn after Lucide (https://lucide.dev), ISC License:
Copyright (c) for portions of Lucide are held by Cole Bemis 2013-2022 as part of Feather (MIT).
All other copyright (c) for Lucide are held by Lucide Contributors 2022.
Permission to use, copy, modify, and/or distribute this software for any purpose with or without
fee is hereby granted, provided that the above copyright notice and this permission notice appear
in all copies.
