#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "usage: shoot.sh <page.html> <out.png> <WIDTHxHEIGHT> [js-to-run-after-load]" >&2
  exit 1
fi

page="$1"; out="$2"; size="$3"; js="${4:-}"
w="${size%x*}"; h="${size#*x}"

chrome=""
for c in \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "$(command -v google-chrome 2>/dev/null || true)" \
  "$(command -v chromium 2>/dev/null || true)" \
  "$(command -v chromium-browser 2>/dev/null || true)"; do
  if [[ -n "$c" && -x "$c" ]]; then chrome="$c"; break; fi
done
[[ -n "$chrome" ]] || { echo "shoot.sh: Chrome or Chromium not found" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

target="$page"
if [[ -n "$js" ]]; then
  dir="$(cd "$(dirname "$page")" && pwd)"
  staged="$dir/.unslop-shoot-$$.html"
  trap 'rm -rf "$work" "$staged"' EXIT
  python3 - "$page" "$staged" "$js" <<'PY'
import sys
src, dst, js = sys.argv[1:4]
s = open(src).read()
tag = "<script>window.addEventListener('load',()=>{" + js + "});</script>"
s = s.replace("</body>", tag + "</body>", 1) if "</body>" in s else s + tag
open(dst, "w").write(s)
PY
  target="$staged"
fi

case "$target" in
  http://*|https://*|file://*) url="$target" ;;
  *) url="file://$(cd "$(dirname "$target")" && pwd)/$(basename "$target")" ;;
esac

"$chrome" --headless=new --user-data-dir="$work/profile" --hide-scrollbars \
  --window-size="$w,$h" --virtual-time-budget=3000 --screenshot="$out" "$url" >/dev/null 2>&1

[[ -s "$out" ]] || { echo "shoot.sh: no screenshot written" >&2; exit 1; }
if (( w < 500 )); then
  echo "shoot.sh: note: headless Chrome lays out at 500px minimum; this ${w}px shot is cropped, not a true narrow layout" >&2
fi
echo "$out"
