#!/usr/bin/env python3
"""Type part of a window's name, press Enter, jump to it."""
import json
import subprocess

def main() -> None:
    out = subprocess.run(["niri", "msg", "--json", "windows"], capture_output=True, text=True, check=True).stdout
    wins = sorted(json.loads(out), key=lambda w: w["id"])
    if not wins:
        return
    lines = [f'{(w.get("app_id") or "?")}  {(w.get("title") or "")[:70]}' for w in wins]
    pick = subprocess.run(
        ["fuzzel", "--dmenu", "--index", "--prompt", "> ", "--width", "60", "--lines", "10"],
        input="\n".join(lines), capture_output=True, text=True,
    ).stdout.strip()
    if pick.isdigit():
        subprocess.run(["niri", "msg", "action", "focus-window", "--id", str(wins[int(pick)]["id"])])

main()
