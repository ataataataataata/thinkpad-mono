#!/bin/sh
# Link each config dir into ~/.config. Existing real dirs are moved to <name>.bak first.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
for dir in "$here"/config/*/; do
  name="$(basename "$dir")"
  target="$HOME/.config/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then mv "$target" "$target.bak"; fi
  ln -sfn "$here/config/$name" "$target"
  echo "linked $name"
done
