# anime-showcase

The originals of one shoot, and the edits made from them.

## Layout

- `photos/originals/` — the camera's JPEGs, as they came off the card, 273 files
  (`_DSC7083.JPG`–`_DSC7355.JPG`). Never edit these in place.
- `photos/edits/` — the edited results, same file names, made from the originals.

The `.ARW` RAW files are not here: they are 23 MB each, and the sandbox has no
RAW decoder. Export from the JPEGs.

## What the shoot is

Sony A7-series stills from `102MSDCF`, shot as RAW+JPEG. Faces and scenery,
daylight, mixed indoor and outdoor. Judge the grade from the photos themselves.

## Editing rules

- Work only from `photos/originals/`, and write every result to `photos/edits/`
  with the same name.
- ImageMagick is the tool (`convert`, `identify`). No ffmpeg needed for stills.
- Keep the result looking like the photograph, not like a filter: correct
  exposure, white balance and contrast first, then a light sharpen after any
  resize, never before.
- Web output: fit the long edge to 2048 px (Full HD), JPEG quality 92, strip
  metadata, sRGB.
- Write a small `scripts/edit.sh` that runs the whole folder, so the same edit
  can be repeated, and say in the PR what it does.
