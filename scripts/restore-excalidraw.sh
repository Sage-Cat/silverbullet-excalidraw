#!/bin/sh
# Reverts patches/excalidraw-sage.patch so the excalidraw submodule is clean again.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
patch_file="$root/patches/excalidraw-sage.patch"
cd "$root/excalidraw"
if git apply --check --reverse "$patch_file" 2>/dev/null; then
  git apply --reverse "$patch_file"
fi
