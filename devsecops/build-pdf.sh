#!/usr/bin/env bash
# devsecops/index.html을 A4 PDF로 만든다. 페이지 내용을 고친 뒤 다시 실행해 PDF를 갱신한다.
# 사용법: ./devsecops/build-pdf.sh  →  assets/docs/devsecops-portfolio.pdf
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="assets/docs/devsecops-portfolio.pdf"
CHROME="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"
"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --run-all-compositor-stages-before-draw --virtual-time-budget=15000 \
  --print-to-pdf="$OUT" "file://$PWD/devsecops/index.html#pdf" 2>/dev/null
echo "$OUT ($(pdfinfo "$OUT" | awk '/^Pages/{print $2}') pages)"
