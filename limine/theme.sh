#!/bin/sh
# Gray boot menu matching the desktop. Touches only the global look lines of limine.conf;
# boot entries are never changed. usage: sudo sh theme.sh   |   sudo sh theme.sh undo
set -eu
conf="${LIMINE_CONF:-/boot/limine.conf}"
orig="$conf.look-before"
keys='^(term_palette|term_palette_bright|term_background|term_foreground|term_background_bright|term_foreground_bright|interface_branding|interface_help_hidden|wallpaper|backdrop|timeout|quiet):'

grep -q '^/' "$conf" || { echo "No boot entries found in $conf, nothing changed."; exit 1; }
tmp=$(mktemp)
if [ "${1:-}" = undo ]; then
  [ -f "$orig" ] || { echo "Nothing to undo."; exit 1; }
  { cat "$orig"; grep -Ev "$keys" "$conf"; } > "$tmp"
else
  [ -f "$orig" ] || grep -E "$keys" "$conf" > "$orig" || true
  { cat <<'LOOK'
timeout: 1
quiet: yes
interface_branding:
interface_help_hidden: yes
backdrop: 0a0a0a
term_palette: 111111;cfa57a;95b89a;d9b87a;a8a8a8;b3a3c9;a8a8a8;c4c4c4
term_palette_bright: 555555;ddbb95;adcbb1;e6cb95;c4c4c4;c8bbda;c4c4c4;e8e8e8
term_background: 000a0a0a
term_foreground: c4c4c4
term_background_bright: 181818
term_foreground_bright: e8e8e8
LOOK
    grep -Ev "$keys" "$conf"; } > "$tmp"
fi
cat "$tmp" > "$conf"
rm -f "$tmp"
grep -E "$keys" "$conf"
