#!/bin/sh
# Volume / brightness change with a small replaceable notification (no extra daemon).
# usage: osd.sh vol up|down|mute   |   osd.sh mic mute   |   osd.sh bright up|down
case "$1 $2" in
  "vol up")      wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+ ;;
  "vol down")    wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
  "vol mute")    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
  "mic mute")    wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle ;;
  "bright up")   brightnessctl -q set 5%+ ;;
  "bright down") brightnessctl -q set 5%- ;;
  *) exit 1 ;;
esac
if [ "$1" = vol ]; then
  out=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
  val=$(echo "$out" | awk '{printf "%d", $2 * 100}')
  case "$out" in *MUTED*) label="Volume  muted" ;; *) label="Volume  $val%" ;; esac
elif [ "$1" = mic ]; then
  out=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)
  case "$out" in *MUTED*) val=0; label="Microphone  muted" ;; *) val=100; label="Microphone  on" ;; esac
else
  val=$(( $(brightnessctl g) * 100 / $(brightnessctl m) )); label="Brightness  $val%"
fi
notify-send -t 1200 -u low -h string:x-canonical-private-synchronous:osd -h "int:value:$val" "$label"
