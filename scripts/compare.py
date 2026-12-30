"""Puts each app screenshot next to the design and counts the pixels that differ. Prints a table."""
import sys
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
SCREENS = {"welcome": "Welcome", "today": "Main", "working": "Working", "profile": "Profile"}
SCALE = 3
TOP, BOTTOM = 59 * SCALE, 20 * SCALE  # the phone draws these: status bar and home line
TOLERANCE = 12  # out of 255, so font smoothing does not count

folder = Path(sys.argv[1])
print("| Screen | Pixels that differ | Target |\n|---|---|---|")
for name, design_name in SCREENS.items():
    for theme in ("light", "dark"):
        shot = folder / f"{name}-{theme}.png"
        if not shot.exists():
            print(f"| {name}, {theme} | no screenshot | under 1% |")
            continue
        design = Image.open(ROOT / "Design/reference" / f"{design_name}{'-dark' if theme == 'dark' else ''}.webp").convert("RGB")
        app = Image.open(shot).convert("RGB")
        if app.size != design.size:
            print(f"| {name}, {theme} | wrong size {app.size} | under 1% |")
            continue
        a, d = np.asarray(app).astype(int), np.asarray(design).astype(int)
        different = np.abs(a - d).max(axis=2) > TOLERANCE
        share = different[TOP:-BOTTOM].mean() * 100
        print(f"| {name}, {theme} | {share:.2f}% | under 1% |")
        marked = np.where(different[..., None], [255, 0, 90], (d + 2 * 255) // 3).astype("uint8")
        sheet = Image.new("RGB", (design.width * 3 + 80, design.height), "white")
        for i, picture in enumerate((design, app, Image.fromarray(marked))):
            sheet.paste(picture, (i * (design.width + 40), 0))
        sheet.resize((sheet.width // 2, sheet.height // 2)).save(folder / f"compare-{name}-{theme}.png")
