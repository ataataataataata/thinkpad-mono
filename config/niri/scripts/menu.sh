#!/bin/sh
# One keyboard menu for the things you would otherwise click in the bar.
dir="$(cd "$(dirname "$0")" && pwd)"
dnd="Do not disturb: off"
[ "$(swaync-client -D)" = true ] && dnd="Do not disturb: on"
choice=$(printf '%s\n' "Windows" "Wi-Fi" "Bluetooth" "Volume mixer" "$dnd" \
  "Night light on/off" "Plain wallpaper on/off" "Screenshot" "Record screen on/off" "Lock" "Suspend" "Log out" "Reboot" "Shut down" \
  | fuzzel --dmenu --prompt "> " --width 28 --lines 14)
case "$choice" in
  "Windows") exec "$dir/windows.py" ;;
  "Wi-Fi") exec "$dir/tui.sh" nmtui ;;
  "Bluetooth") exec "$dir/tui.sh" bluetui ;;
  "Volume mixer") exec pavucontrol ;;
  "Do not disturb"*) exec swaync-client -d -sw ;;
  "Night light on/off")
    if pgrep -x wlsunset >/dev/null; then pkill -x wlsunset
    else setsid wlsunset -S 07:00 -s 19:30 -t 4500 -T 6500 >/dev/null 2>&1 & fi ;;
  "Plain wallpaper on/off") exec "$dir/wallpaper.sh" ;;
  "Screenshot") sleep 0.3; exec niri msg action screenshot ;;
  "Record screen on/off") exec "$dir/record.sh" ;;
  "Lock") exec "$dir/lock.sh" ;;
  "Suspend") exec systemctl suspend ;;
  "Log out") exec "$dir/confirm.sh" "Log out" ;;
  "Reboot") exec "$dir/confirm.sh" "Reboot" ;;
  "Shut down") exec "$dir/confirm.sh" "Shut down" ;;
esac
