#!/bin/sh
# Builds the editor bundle against the patched excalidraw sources and leaves the
# excalidraw submodule clean afterwards: after a pass, a failure or an interrupt.
set -u
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root" || exit 1
sh scripts/apply-excalidraw-patch.sh || exit 1
trap 'sh "$root/scripts/restore-excalidraw.sh"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
yarn --cwd editor build || exit $?
cp editor/dist/excalidraw_editor.js Silverbullet-Excalidraw/excalidraw_editor.js
