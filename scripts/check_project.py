"""Fast checks that need no Mac: Swift syntax, that every picture and font the code names exists, and colours."""
import json
import re
import sys
from pathlib import Path

import tree_sitter_swift
from fontTools.ttLib import TTFont
from tree_sitter import Language, Parser

ROOT = Path(__file__).resolve().parent.parent
problems = []
parser = Parser(Language(tree_sitter_swift.language()))


def errors(node):
    if node.type == "ERROR" or node.is_missing:
        yield node
    for child in node.children:
        yield from errors(child)


files = sorted((ROOT / "Krom").rglob("*.swift")) + sorted((ROOT / "Packages").glob("*/[ST]*/**/*.swift"))
code = {f: f.read_text() for f in files}
for f, text in code.items():
    for node in errors(parser.parse(text.encode()).root_node):
        problems.append(f"{f.relative_to(ROOT)}:{node.start_point[0] + 1}: syntax")
app = "\n".join(t for f, t in code.items() if "Krom/" in str(f.relative_to(ROOT)))

catalog = ROOT / "Krom/Resources/Assets.xcassets"
have = {p.stem for p in catalog.glob("*.imageset")}
icons = {p.stem for p in (catalog / "Icons").glob("*.imageset")}
for name in re.findall(r'Picture3D\("([\w-]+)"', app):
    if name not in have:
        problems.append(f"no 3D picture called {name}")
tabs = {"tab-" + t for t in re.search(r"case (today, hours, leave, pay)", app)[1].split(", ")}
used = set(re.findall(r'LineIcon\("([\w-]+)",', app)) | set(re.findall(r'(?:icon: |link\(|switchLabel\()"([\w-]+)"', app)) | tabs
problems += [f"no line icon called {n}" for n in sorted(used - icons)]
for contents in catalog.rglob("Contents.json"):
    for image in json.loads(contents.read_text()).get("images", []):
        if "filename" in image and not (contents.parent / image["filename"]).exists():
            problems.append(f"{contents.parent.name}: {image['filename']} is missing")

fonts = {TTFont(f)["name"].getDebugName(6): f.name for f in (ROOT / "Krom/Resources/Fonts").glob("*.ttf")}
listed = set(re.findall(r"- (\S+\.ttf)", (ROOT / "project.yml").read_text()))
for name in set(re.findall(r'"((?:Geist|GeistMono|KantumruyPro)-\w+)"', app)):
    if name not in fonts:
        problems.append(f"no font called {name}")
if set(fonts.values()) != listed:
    problems.append("the font list in project.yml does not match the font files")

for f, text in code.items():
    if "/Features/" in str(f) and re.search(r"0x[0-9A-Fa-f]{6,8}|Color\(red|#colorLiteral", text):
        problems.append(f"{f.name}: a colour is typed into a screen")

print("\n".join(problems) or f"All good: {len(files)} Swift files, {len(have)} pictures, {len(icons)} line icons, {len(fonts)} fonts.")
sys.exit(bool(problems))
