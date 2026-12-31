#!/bin/sh
# Click on the focus indicator: open the timer in a small window under the bar, click again to close it.
pkill -f '^alacritty --class focus-popup' && exit 0
exec alacritty --class focus-popup -o font.size=10 -e env FOCUS_NOASK=1 "$HOME/.local/bin/focus" watch
