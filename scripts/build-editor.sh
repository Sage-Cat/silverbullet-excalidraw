#!/bin/sh
# Builds the editor bundle against the patched excalidraw sources and leaves the
# excalidraw submodule clean afterwards, whether the build passed or failed.
set -u
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
sh scripts/apply-excalidraw-patch.sh || exit 1
yarn --cwd editor build
status=$?
sh scripts/restore-excalidraw.sh
[ "$status" -eq 0 ] || exit "$status"
cp editor/dist/excalidraw_editor.js Silverbullet-Excalidraw/excalidraw_editor.js
