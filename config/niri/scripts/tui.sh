#!/bin/sh
# Small floating terminal for TUI tools (nmtui, bluetui...), recolored to the Focus palette.
# Usage: tui.sh command [args...]
#
# nmtui draws with newt, which has its own colors (blue/gray by default). NEWT_COLORS overrides them.
export NEWT_COLORS='
  root=,black
  roottext=lightgray,black
  window=lightgray,black
  border=gray,black
  shadow=,black
  title=white,black
  label=lightgray,black
  textbox=lightgray,black
  acttextbox=black,lightgray
  listbox=lightgray,black
  actlistbox=black,lightgray
  sellistbox=white,black
  actsellistbox=black,lightgray
  button=lightgray,black
  actbutton=black,lightgray
  compactbutton=lightgray,black
  entry=white,black
  disentry=gray,black
  checkbox=lightgray,black
  actcheckbox=black,lightgray
  helpline=gray,black
  emptyscale=,gray
  fullscale=,white
'
# bluetui has no color settings: it uses the terminal's ANSI colors. In these popups only, ANSI black is
# true black and green/yellow/blue become neutral grays, so borders and headers stay calm.
exec alacritty --class float-tui \
  -o window.padding.x=14 -o window.padding.y=12 -o font.size=12 \
  -o 'colors.normal.black="#0a0a0a"' \
  -o 'colors.normal.green="#808080"' -o 'colors.bright.green="#a1a1a1"' \
  -o 'colors.normal.yellow="#c4c4c4"' -o 'colors.bright.yellow="#c4c4c4"' \
  -o 'colors.normal.blue="#a1a1a1"' -o 'colors.bright.blue="#c4c4c4"' \
  -e "$@"
