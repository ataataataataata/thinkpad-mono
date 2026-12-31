#!/bin/sh
# Put the Focus layer after Draftpaper's block in GTK 4 css, and into the GTK 3 user css
# (Firefox and older apps). Safe to re-run: only the block between the "focus" markers is replaced.
# Run it again after `draftpaper apply`.
set -e
src="$(cd "$(dirname "$0")" && pwd)/focus-gtk4.css"
mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0"
for css in "$HOME/.config/gtk-4.0/gtk.css" "$HOME/.config/gtk-3.0/gtk.css"; do
  touch "$css"
  sed -i '/^\/\* focus begin/,/^\/\* focus end/d' "$css"
  { echo '/* focus begin: written by ~/dotfiles/gtk/apply.sh */'; cat "$src"; echo '/* focus end */'; } >> "$css"
  echo "applied to $css"
done
