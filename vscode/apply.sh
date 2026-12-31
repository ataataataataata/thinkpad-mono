#!/bin/sh
# Link the Focus settings into VS Code. Run after installing `code`, and once it has been opened once.
# An existing settings.json is moved to settings.json.bak first, nothing is lost.
set -e
src="$(cd "$(dirname "$0")" && pwd)/settings.json"
for dir in "$HOME/.config/Code - OSS/User" "$HOME/.config/Code/User"; do
  [ -d "$(dirname "$dir")" ] || continue
  mkdir -p "$dir"
  if [ -e "$dir/settings.json" ] && [ ! -L "$dir/settings.json" ]; then mv "$dir/settings.json" "$dir/settings.json.bak"; fi
  ln -sfn "$src" "$dir/settings.json"
  echo "linked $dir/settings.json"
done
