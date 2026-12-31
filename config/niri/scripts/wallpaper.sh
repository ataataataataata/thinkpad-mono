#!/bin/sh
# Switch between the shortcut sheet and a plain background. The plain one is a second swaybg
# drawn on top, so switching back only has to close it.
if pgrep -f '^swaybg -c' >/dev/null; then pkill -f '^swaybg -c'
else setsid -f swaybg -c '#0a0a0a' >/dev/null 2>&1; fi
