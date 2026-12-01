#!/usr/bin/env bash
# Renders the CV to A4 PDFs with headless Chrome/Edge.
#   cv.html        -> can-erdem-tukenmez-cv.pdf         ATS-friendly, served by the site
#   cv-visual.html -> can-erdem-tukenmez-cv-visual.pdf  designed two-column version
# Usage: ./cv/build.sh
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
for B in "/c/Program Files/Google/Chrome/Application/chrome.exe" \
         "/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe" \
         "$(command -v google-chrome || true)" "$(command -v chromium || true)"; do
  [ -n "$B" ] && [ -x "$B" ] && BROWSER="$B" && break
done
: "${BROWSER:?No Chrome/Edge found}"

render() { # render <html> <pdf>
  local src pdf
  if command -v cygpath >/dev/null; then src="file:///$(cygpath -m "$DIR/$1")"; pdf="$(cygpath -w "$DIR/$2")"; else src="file://$DIR/$1"; pdf="$DIR/$2"; fi
  "$BROWSER" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 \
    --user-data-dir="${TMPDIR:-/tmp}/cv-chrome-profile" --print-to-pdf="$pdf" "$src" >/dev/null 2>&1
  ls -la "$DIR/$2"
}

render cv.html can-erdem-tukenmez-cv.pdf
render cv-visual.html can-erdem-tukenmez-cv-visual.pdf
cp "$DIR/can-erdem-tukenmez-cv.pdf" "$DIR/../CetukenmezCVApp/wwwroot/can-erdem-tukenmez-cv.pdf"
