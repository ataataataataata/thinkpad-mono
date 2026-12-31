#!/bin/sh
# Leave only Niri in the login screen's session list. Nothing is uninstalled (GDM needs GNOME).
# NoExtract keeps package updates from bringing the entries back.
# usage: sudo sh niri-only.sh   |   sudo sh niri-only.sh undo
set -eu
root="${ROOT:-}"
dir="$root/usr/share/wayland-sessions"
hidden="$root/usr/share/wayland-sessions.hidden"
conf="$root/etc/pacman.conf"
line='NoExtract = usr/share/wayland-sessions/gnome.desktop usr/share/wayland-sessions/draftpaper.desktop'

[ -f "$dir/niri.desktop" ] || { echo "niri.desktop is missing, nothing changed."; exit 1; }
if [ "${1:-}" = undo ]; then
  for f in gnome draftpaper; do [ ! -f "$hidden/$f.desktop" ] || mv "$hidden/$f.desktop" "$dir/"; done
  sed -i "\|^$line\$|d" "$conf"
else
  mkdir -p "$hidden"
  for f in gnome draftpaper; do [ ! -f "$dir/$f.desktop" ] || mv "$dir/$f.desktop" "$hidden/"; done
  grep -qxF "$line" "$conf" || sed -i "/^\[options\]/a $line" "$conf"
fi
echo "Sessions now:"; ls "$dir"
