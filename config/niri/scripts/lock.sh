#!/bin/sh
# Lock with hyprlock and return once it is up, so swayidle can suspend afterwards.
# If hyprlock cannot start, swaylock locks instead.
pgrep -x hyprlock >/dev/null && exit 0
setsid -f hyprlock >/dev/null 2>&1
sleep 1
pgrep -x hyprlock >/dev/null || exec swaylock -f
