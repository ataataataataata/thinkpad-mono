#!/bin/sh
# Themed confirmation for the actions that end your session. "Cancel" is first, so a stray Enter does nothing.
# usage: confirm.sh "Log out" | "Reboot" | "Shut down"
action="$1"
answer=$(printf '%s\n' "Cancel" "Yes, $(echo "$action" | tr 'A-Z' 'a-z')" | fuzzel --dmenu --prompt "$action? " --width 28 --lines 2)
case "$answer" in
  Yes*) ;;
  *) exit 0 ;;
esac
case "$action" in
  "Log out") exec niri msg action quit --skip-confirmation ;;
  "Reboot") exec systemctl reboot ;;
  "Shut down") exec systemctl poweroff ;;
esac
