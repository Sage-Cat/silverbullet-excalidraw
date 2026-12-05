#!/bin/sh
# Reverts patches/excalidraw-sage.patch and checks that the excalidraw submodule
# is clean again; fails loudly when it is not.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
patch_file="$root/patches/excalidraw-sage.patch"
cd "$root/excalidraw"
if git apply --check --reverse "$patch_file" 2>/dev/null; then
  git apply --reverse "$patch_file"
fi
if ! git diff --quiet; then
  echo "error: the excalidraw submodule still has changes after reverting excalidraw-sage.patch:" >&2
  git diff --stat >&2
  exit 1
fi
