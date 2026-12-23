#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$ROOT/photos/originals"
DST="$ROOT/photos/edits"
JOBS="${JOBS:-$(nproc)}"

mkdir -p "$DST"

edit_one() {
  local src="$1"
  local rel="${src#"$SRC"/}"
  local dst="$DST/$rel"
  local tmp
  tmp="$(mktemp "${dst}.tmp.XXXXXX")"
  trap 'rm -f "$tmp"' RETURN
  convert "$src" \
    -auto-orient \
    -contrast-stretch 0.5%x0.5% \
    -resize '2048x2048>' \
    -modulate 100,105,100 \
    -unsharp 0x0.6+0.5+0.01 \
    -strip \
    -colorspace sRGB \
    -type TrueColor \
    -quality 88 \
    "jpg:$tmp"
  mv -f "$tmp" "$dst"
  trap - RETURN
}

export SRC DST
export -f edit_one

find "$SRC" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' \) -print0 \
  | sort -z \
  | xargs -0 -r -n1 -P "$JOBS" bash -c 'edit_one "$1"' _
