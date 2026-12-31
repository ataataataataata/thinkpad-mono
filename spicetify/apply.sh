#!/bin/sh
# Apply the Focus colors to the Spotify app installed by spotify-launcher.
# Run once after logging in to Spotify, and again after Spotify updates itself.
set -e
app="$HOME/.local/share/spotify-launcher/install/usr/share/spotify"
prefs="$HOME/.config/spotify/prefs"
[ -d "$app" ] || { echo "Open spotify-launcher once first."; exit 1; }
[ -f "$prefs" ] || { echo "Log in to Spotify once, then close it."; exit 1; }
PATH="$HOME/.local/bin:$PATH"
spicetify -n config >/dev/null 2>&1 || true
mkdir -p "$HOME/.config/spicetify/Themes"
ln -sfn "$(cd "$(dirname "$0")" && pwd)/Focus" "$HOME/.config/spicetify/Themes/Focus"
spicetify config spotify_path "$app" prefs_path "$prefs"
spicetify config current_theme Focus color_scheme focus inject_css 1 replace_colors 1
# No theme scripts, no update check, no extra features. One bundled extension: Vim-style keys
# (it needs expose_apis).
spicetify config inject_theme_js 0 check_spicetify_update 0 experimental_features 0 home_config 0 expose_apis 1
spicetify config extensions keyboardShortcut.js
spicetify backup apply
