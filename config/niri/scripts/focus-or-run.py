#!/usr/bin/env python3
"""Usage: focus-or-run.py APP_ID COMMAND [ARGS...]
If a window with that app-id is open, focus it. Otherwise start the command."""
import json
import subprocess
import sys

def main() -> None:
    app_id, cmd = sys.argv[1], sys.argv[2:]
    out = subprocess.run(["niri", "msg", "--json", "windows"], capture_output=True, text=True, check=True).stdout
    match = [w for w in json.loads(out) if w.get("app_id") == app_id]
    if match:
        subprocess.run(["niri", "msg", "action", "focus-window", "--id", str(match[0]["id"])])
    else:
        subprocess.Popen(cmd, start_new_session=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

main()
