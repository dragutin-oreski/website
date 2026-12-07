#!/usr/bin/env bash
# Print the CV page to PDF with headless Chrome: both versions, A4.
#   cv/build.sh            -> dragutin_oreski_cv.pdf (one page) and dragutin_oreski_cv_detailed.pdf (two pages) in the site root
#   cv/build.sh OUT_DIR    -> the same two files in OUT_DIR (for a preview)
# Fails if any column runs past the bottom of its sheet.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
out_dir="${1:-$here/..}"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
page="file://$here/index.html"
status=0

build() {
    local mode="$1" out="$2" want_pages="$3"
    local overflow pages
    overflow=$("$chrome" --headless=new --disable-gpu --virtual-time-budget=10000 \
        --dump-dom "$page?print=$mode" 2>/dev/null | grep -o 'data-overflow="[^"]*"' | head -1 || true)
    "$chrome" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=10000 \
        --print-to-pdf="$out" "$page?print=$mode" 2>/dev/null
    pages=$(pdfinfo "$out" 2>/dev/null | awk '/^Pages:/ {print $2}')
    echo "Wrote $out ($pages page(s)) ${overflow:-data-overflow unknown}"
    if [ "$pages" != "$want_pages" ]; then echo "  expected $want_pages page(s)" >&2; status=1; fi
    case "$overflow" in *'"none"'*) ;; *) echo "  text overflows a sheet: shorten it or tighten spacing" >&2; status=1 ;; esac
}

build short "$out_dir/dragutin_oreski_cv.pdf" 1
build long  "$out_dir/dragutin_oreski_cv_detailed.pdf" 2
exit $status
