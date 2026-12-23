#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_DIR="$ROOT_DIR/photos/originals"
OUT_DIR="$ROOT_DIR/photos/edits"

if [ ! -d "$SRC_DIR" ]; then
  echo "Missing source directory: $SRC_DIR" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

while IFS= read -r -d '' src; do
  name="${src##*/}"
  dest="$OUT_DIR/$name"
  tmp="$OUT_DIR/.${name}.tmp"

  convert "$src" \
    -auto-orient \
    -colorspace sRGB \
    -contrast-stretch 0.5%x0.5% \
    -sigmoidal-contrast 2,50% \
    -modulate 100,106,100 \
    -resize '2048x2048>' \
    -unsharp 0x0.75+0.5+0.008 \
    -type TrueColor \
    -colorspace sRGB \
    -strip \
    -interlace Plane \
    -sampling-factor 4:2:0 \
    -quality 88 \
    "jpg:$tmp"

  mv -f "$tmp" "$dest"
done < <(find "$SRC_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' \) -print0 | sort -z)
