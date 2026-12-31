#!/bin/sh
# Small power menu on top of fuzzel. Picking an entry runs it immediately.
choice=$(printf 'Lock\nSuspend\nLog out\nReboot\nShut down\n' | fuzzel --dmenu --prompt "> " --width 20 --lines 5)
case "$choice" in
  Lock) /home/ata/.config/niri/scripts/lock.sh ;;
  Suspend) systemctl suspend ;;
  "Log out") niri msg action quit --skip-confirmation ;;
  Reboot) systemctl reboot ;;
  "Shut down") systemctl poweroff ;;
esac
