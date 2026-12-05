#!/bin/sh
# Applies patches/excalidraw-sage.patch to the excalidraw submodule working tree.
# Idempotent: does nothing when the patch is already applied, fails loudly when
# the patch matches neither the clean nor the patched tree.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
patch_file="$root/patches/excalidraw-sage.patch"
cd "$root/excalidraw"
if git apply --check "$patch_file" 2>/dev/null; then
  git apply "$patch_file"
  echo "excalidraw-sage.patch applied"
elif git apply --check --reverse "$patch_file" 2>/dev/null; then
  echo "excalidraw-sage.patch already applied"
else
  echo "error: excalidraw-sage.patch does not apply to the excalidraw submodule" >&2
  exit 1
fi
