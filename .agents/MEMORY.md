# Repository memory

What AI Office's Agents have learned about this repository, one entry per line. Every Agent reads it at the start of a task. The Floor's Manager curates it through pull requests, merging duplicates and dropping stale entries: change it the same way.

- This repository has no test runner or CI; tests live in `tests/edit_test.sh` and run with `bash tests/edit_test.sh`.
- The sandbox has `core.filemode=false`, so `chmod +x` is not recorded; use `git update-index --chmod=+x` to commit an executable file.
- Only ImageMagick 6 is installed (`convert`/`identify`, no `magick`).
