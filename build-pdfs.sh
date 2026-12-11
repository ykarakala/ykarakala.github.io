#!/bin/zsh
# Regenerate the downloadable PDFs from their HTML sources:
#   resume.html  -> "YUGANDHAR REDDYW.pdf"   (must be 1-2 pages)
#   profile.html -> KYR_timeline_profile.pdf (must be 1 page)
# Usage: ./build-pdfs.sh [output-dir]   (default: this folder)
# Needs Google Chrome. Uses Century Gothic and Calibri bundled with Microsoft Word.
set -euo pipefail

cd "${0:A:h}"
OUT="${1:-.}"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

build() {
  local src="$1" dest="$2" max_pages="$3"
  "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
    --allow-file-access-from-files --run-all-compositor-stages-before-draw \
    --virtual-time-budget=5000 \
    --print-to-pdf="$dest" "file://$PWD/$src" 2>/dev/null
  local pages
  pages=$(python3 -c 'import re,sys; print(len(re.findall(rb"/Type\s*/Page[^s]", open(sys.argv[1],"rb").read())))' "$dest")
  if (( pages < 1 || pages > max_pages )); then
    echo "ERROR: $dest has $pages pages (limit $max_pages). Shorten $src and rebuild." >&2
    exit 1
  fi
  echo "built $dest ($pages page(s))"
}

build resume.html  "$OUT/YUGANDHAR REDDYW.pdf"     2
build profile.html "$OUT/KYR_timeline_profile.pdf" 1
