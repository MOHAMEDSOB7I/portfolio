#!/bin/sh
# Regenerate the CV PDFs from the HTML sources in this folder:
#   cv.html    -> ../assets/mohamed-sobhi-cv.pdf     (Arabic)
#   cv-en.html -> ../assets/mohamed-sobhi-cv-en.pdf  (English)
# Requires: Google Chrome (or Chromium) installed.
cd "$(dirname "$0")" || exit 1
google-chrome --headless --disable-gpu --no-sandbox --allow-file-access-from-files \
  --no-pdf-header-footer --virtual-time-budget=4000 \
  --print-to-pdf=../assets/mohamed-sobhi-cv.pdf cv.html
echo "wrote ../assets/mohamed-sobhi-cv.pdf"

google-chrome --headless --disable-gpu --no-sandbox --allow-file-access-from-files \
  --no-pdf-header-footer --virtual-time-budget=4000 \
  --print-to-pdf=../assets/mohamed-sobhi-cv-en.pdf cv-en.html
echo "wrote ../assets/mohamed-sobhi-cv-en.pdf"
