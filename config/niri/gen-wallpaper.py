#!/usr/bin/env python3
"""Render the niri shortcut cheat sheet onto a black wallpaper.

Edit SECTIONS when you change binds in config.kdl, then run this script again.
"""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

OUT = Path.home() / ".config/niri/wallpaper.png"
W, H = 1920, 1200
BG, TEXT, MUTED, ACCENT = "#0a0a0a", "#a1a1a1", "#4e4e4e", "#a8a8a8"

SECTIONS = [
    ("apps", [("Mod+Enter / Mod+D", "terminal / launcher"), ("Mod+B / Mod+E", "browser / files"), ("Mod+Alt+M", "music"), ("Mod+Q", "close window")]),
    ("menus", [("Mod+Space", "command menu"), ("Mod+/", "window switcher")]),
    ("move around", [("Mod+H / L", "column left / right"), ("Mod+J / K", "window down / up"), ("Mod+Ctrl+H/J/K/L", "move it"), ("Mod+Shift+H/L", "other monitor")]),
    ("resize", [("Mod+R", "cycle width"), ("Mod+Alt+R", "equal widths"), ("Mod+- / Mod+=", "narrower / wider"), ("Mod+Shift+- / =", "shorter / taller"), ("Mod+F", "maximize column"), ("Mod+Shift+F", "fullscreen"), ("Mod+C", "center column"), ("Mod+, / Mod+.", "stack / unstack windows"), ("Mod+V", "float / tile")]),
    ("workspaces", [("Mod+1..4", "go to"), ("Mod+Shift+1..4", "send column"), ("Mod+O", "overview")]),
    ("more", [("Print / Mod+Print", "screenshot / record"), ("Mod+Alt+L", "lock screen"), ("Mod+Shift+/", "all hotkeys"), ("Mod+Shift+E", "quit niri")]),
]

# Second column, left of the Niri one: the editor keys (see nvim/init.lua).
NVIM = [
    ("nvim: modes", [("i", "start typing"), ("Esc", "back to normal"), ("v", "select")]),
    ("nvim: move", [("h j k l", "left down up right"), ("w / b", "next / previous word"), ("gg / G", "top / bottom"), ("Ctrl+h/j/k/l", "other split")]),
    ("nvim: edit", [("dd", "delete line"), ("yy / p", "copy / paste"), ("u / Ctrl+r", "undo / redo"), ("/text  n", "search, next"), ("Tab", "pick completion")]),
    ("nvim: files", [("Space f", "find file"), ("Space g", "search in project"), ("Space e", "file explorer"), ("Space o", "recent files"), ("Space ?", "all shortcuts"), ("Space w", "save"), ("Space q", "quit"), ("gd", "go to definition")]),
    ("nvim: code", [("Space r", "run this file"), ("Space t", "terminal below"), ("Space =", "format file"), ("Space u", "undo tree"), ("Space m", "manual page of word")]),
]
NVIM_KEY_COL = 180

def load_font(size: int) -> ImageFont.FreeTypeFont:
    for path in (
        "/usr/share/fonts/TTF/JetBrainsMonoNerdFont-Regular.ttf",
        "/usr/share/fonts/TTF/DejaVuSansMono.ttf",
    ):
        if Path(path).exists():
            return ImageFont.truetype(path, size)
    return ImageFont.load_default()

# Tight enough to clear the bar on a 1080p screen, which crops 60px off the top and bottom.
ROW_H, HEAD_H, GAP = 27, 30, 12
KEY_COL = 275

def block_size() -> tuple[int, int]:
    rows = sum(len(r) for _, r in SECTIONS)
    height = len(SECTIONS) * (HEAD_H + GAP) + rows * ROW_H - GAP
    return KEY_COL + 360, height

def main() -> None:
    img = Image.new("RGB", (W, H), BG)
    draw = ImageDraw.Draw(img)
    head, body = load_font(20), load_font(22)
    # Centered both ways: survives `fill` cropping on 16:9 and 16:10 monitors.
    _, bh = block_size()
    gap = 565                              # nvim column to niri column
    wide = max(draw.textlength(label, font=body) for _, rows in SECTIONS for _, label in rows)
    left = int((W - (gap + KEY_COL + wide)) // 2)
    x, y = left + gap, (H - bh) // 2
    for title, rows in SECTIONS:
        draw.text((x, y), title, font=head, fill=ACCENT)
        y += HEAD_H
        for keys, label in rows:
            draw.text((x, y), keys, font=body, fill="#8a8a8a")
            draw.text((x + KEY_COL, y), label, font=body, fill=MUTED)
            y += ROW_H
        y += GAP
    x, y = left, (H - bh) // 2             # same top edge as the Niri column
    for title, rows in NVIM:
        draw.text((x, y), title, font=head, fill=ACCENT)
        y += HEAD_H
        for keys, label in rows:
            draw.text((x, y), keys, font=body, fill="#8a8a8a")
            draw.text((x + NVIM_KEY_COL, y), label, font=body, fill=MUTED)
            y += ROW_H
        y += GAP
    img.save(OUT)

if __name__ == "__main__":
    main()
