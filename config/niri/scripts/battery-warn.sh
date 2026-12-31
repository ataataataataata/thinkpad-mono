#!/bin/sh
# Notify once at 20% and once at 10% while discharging. Charging resets both.
# BAT_DIR can be overridden for testing.
bat="${BAT_DIR:-/sys/class/power_supply/BAT0}"
warned=100
while :; do
  cap=$(cat "$bat/capacity" 2>/dev/null) || exit 0
  if [ "$(cat "$bat/status")" != "Discharging" ]; then
    warned=100
  elif [ "$cap" -le 10 ] && [ "$warned" -gt 10 ]; then
    notify-send -u critical "Battery $cap%" "Plug in now."
    warned=10
  elif [ "$cap" -le 20 ] && [ "$warned" -gt 20 ]; then
    notify-send "Battery $cap%" "Time to find a socket."
    warned=20
  fi
  [ -n "$ONCE" ] && exit 0
  sleep 60
done
