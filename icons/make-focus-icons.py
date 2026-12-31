#!/usr/bin/env python3
"""Build the user icon theme "Focus": Adwaita, but its blue folder icons turned neutral gray.

Output: ~/.local/share/icons/Focus (no sudo). Switch with:
  gsettings set org.gnome.desktop.interface icon-theme 'Focus'
Go back with:  gsettings set org.gnome.desktop.interface icon-theme 'Adwaita'
Re-run this script after Adwaita updates.
"""
import colorsys
import re
import shutil
from pathlib import Path

SRC = Path("/usr/share/icons/Adwaita/scalable/places")
OUT = Path.home() / ".local/share/icons/Focus"
HEX = re.compile(r"#([0-9a-fA-F]{6})\b")

def to_gray_if_blue(match: re.Match) -> str:
    r, g, b = (int(match.group(1)[i:i + 2], 16) for i in (0, 2, 4))
    h, l, s = colorsys.rgb_to_hls(r / 255, g / 255, b / 255)
    is_blue = 0.5 <= h <= 0.72 and s > 0.15
    if not is_blue:
        return match.group(0)
    # keep the original lightness, drop the color; slightly darker so folders sit calmly on black
    v = int(max(0, min(255, (l * 0.92) * 255)))
    return f"#{v:02x}{v:02x}{v:02x}"

def main() -> None:
    if OUT.exists():
        shutil.rmtree(OUT)
    dest = OUT / "scalable/places"
    dest.mkdir(parents=True)
    count = 0
    for svg in sorted(SRC.glob("*.svg")):
        text = svg.read_text()
        new = HEX.sub(to_gray_if_blue, text)
        if new != text:
            (dest / svg.name).write_text(new)
            count += 1
    (OUT / "index.theme").write_text(
        "[Icon Theme]\nName=Focus\nComment=Adwaita with neutral gray folders\nInherits=Adwaita\n"
        "Directories=scalable/places\n\n"
        "[scalable/places]\nContext=Places\nSize=64\nMinSize=8\nMaxSize=512\nType=Scalable\n"
    )
    print(f"recolored {count} icons -> {OUT}")

main()
