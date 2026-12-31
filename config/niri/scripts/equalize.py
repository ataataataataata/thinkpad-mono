#!/usr/bin/env python3
"""Give every column on the current workspace the same width (2 columns: 50/50, 3: a third each).
Run with --dry to only print what it would do."""
import json
import subprocess
import sys

DRY = "--dry" in sys.argv

def niri(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run(["niri", "msg", *args], capture_output=True, text=True)

def main() -> None:
    windows = json.loads(niri("--json", "windows").stdout)
    workspaces = json.loads(niri("--json", "workspaces").stdout)
    ws = next((w["id"] for w in workspaces if w.get("is_focused")), None)
    tiled = [w for w in windows if w["workspace_id"] == ws and (w.get("layout") or {}).get("pos_in_scrolling_layout")]
    columns = sorted({w["layout"]["pos_in_scrolling_layout"][0] for w in tiled})
    n = len(columns)
    if n < 2:
        print("nothing to equalize (needs 2+ tiled columns)")
        return
    focused = next((w["id"] for w in tiled if w.get("is_focused")), None)
    exact, rounded = f"{100 / n:.2f}%", f"{round(100 / n)}%"
    print(f"{n} columns -> {exact} each")
    if DRY:
        return
    niri("action", "focus-column-first")
    for i in range(n):
        if niri("action", "set-column-width", exact).returncode != 0:
            niri("action", "set-column-width", rounded)
        if i < n - 1:
            niri("action", "focus-column-right")
    if focused is not None:
        niri("action", "focus-window", "--id", str(focused))

main()
