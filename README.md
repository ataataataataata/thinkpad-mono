# thinkpad-mono

A quiet, black, keyboard-first [Niri](https://github.com/YaLTeR/niri) setup for a ThinkPad on CachyOS.
No animations, no blur, no accent color: black and grays, one font (JetBrains Mono). Runs as a second session next to GNOME.

![Desktop with the shortcut sheet](screenshots/desktop.png)
![Editor and terminal](screenshots/windows.png)
![Command menu](screenshots/menu.png)

## What is inside

- Niri, Waybar (with a power mode switcher), fuzzel, swaync
- hyprlock showing only a block clock, with swaylock as the fallback
- Themes for Alacritty, Neovim, GTK, Firefox, Brave, zathura, ncspot, micro, tmux, VS Code
- Stock Niri keybindings are kept; custom actions only use keys Niri leaves free

## Install

`./install.sh` links everything in `config/` into `~/.config` (existing folders are renamed to `*.bak`).
Other folders (`gtk`, `firefox`, `nvim`, ...) are applied by hand.

Before using it elsewhere, change the absolute `/home/ata/...` paths and the `output` blocks in
`config/niri/config.kdl`, then run `python3 config/niri/gen-wallpaper.py`.
