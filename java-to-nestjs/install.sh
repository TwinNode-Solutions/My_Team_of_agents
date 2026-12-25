#!/bin/sh
# ./install.sh [project-folder]   (no folder: your user folder). Existing files are kept.
set -e
here=$(cd "$(dirname "$0")" && pwd)
target="${1:-$HOME}/.claude"
for kind in skills agents; do
  mkdir -p "$target/$kind"
  for item in "$here/$kind"/*; do
    name=$(basename "$item")
    if [ -e "$target/$kind/$name" ]; then echo "kept (already there): $kind/$name"
    else cp -R "$item" "$target/$kind/$name"; echo "installed: $kind/$name"; fi
  done
done
