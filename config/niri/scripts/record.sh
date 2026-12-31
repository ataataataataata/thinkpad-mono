#!/bin/sh
# Toggle screen recording of the focused monitor. Video only, saved in ~/Videos as mp4.
# Run once to start, again to stop (SIGINT lets wf-recorder finish the file properly).
if pgrep -x wf-recorder >/dev/null; then
  pkill -INT -x wf-recorder
  notify-send "Recording saved" "~/Videos"
  exit 0
fi
mkdir -p "$HOME/Videos"
out=$(niri msg --json focused-output | python3 -I -c 'import json,sys; print(json.load(sys.stdin)["name"])')
file="$HOME/Videos/recording-$(date +%Y-%m-%d_%H-%M-%S).mp4"
notify-send "Recording started" "Mod+Print stops it"
exec wf-recorder -o "$out" -f "$file"
