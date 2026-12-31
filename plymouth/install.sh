#!/bin/sh
# Needs sudo. Installs the theme and rebuilds the initramfs (about a minute).
# Undo with: sudo plymouth-set-default-theme -R cachyos
set -e
here="$(cd "$(dirname "$0")" && pwd)"
sudo rm -rf /usr/share/plymouth/themes/focus
sudo cp -r "$here/focus" /usr/share/plymouth/themes/focus
sudo plymouth-set-default-theme -R focus
