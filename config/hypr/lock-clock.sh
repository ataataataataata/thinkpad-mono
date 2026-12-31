#!/usr/bin/env python3
# Current time in the block digits of the `focus` timer screen (same font, 2x wide).
import time

FONT = {
    "0": ("███", "█ █", "█ █", "█ █", "███"),
    "1": ("██ ", " █ ", " █ ", " █ ", "███"),
    "2": ("███", "  █", "███", "█  ", "███"),
    "3": ("███", "  █", "███", "  █", "███"),
    "4": ("█ █", "█ █", "███", "  █", "  █"),
    "5": ("███", "█  ", "███", "  █", "███"),
    "6": ("███", "█  ", "███", "█ █", "███"),
    "7": ("███", "  █", "  █", "  █", "  █"),
    "8": ("███", "█ █", "███", "█ █", "███"),
    "9": ("███", "█ █", "███", "  █", "███"),
    ":": (" ", "█", " ", "█", " "),
}

now = time.strftime("%H:%M")
rows = [" ".join("".join(c * 2 for c in FONT[ch][row]) for ch in now) for row in range(5)]
# Rows overlap slightly, otherwise a thin seam shows between the block characters.
print('<span line_height="0.88">' + "\n".join(rows) + "</span>")
