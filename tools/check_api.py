#!/usr/bin/env python3
"""Is API.md complete? Every public call and option in src/ and addons/ has to be named in it, every call it names has
to exist, and the size that it and README.md give has to be about right. Run by tools/build.sh, so an addition that isn't
written down stops the build."""
import re, sys, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
api = (root / "API.md").read_text()
src = {f.name: f.read_text() for f in sorted((root / "src").glob("*.lua"))}
addons = {f.stem: f.read_text() for f in sorted((root / "addons").glob("*.lua"))}

# Kept so that older scripts run, or for the library itself; nothing a new script should use.
SKIP_CALLS = set("""SetLanguage T Log ShowSetup UpdateDependencyBoxes UpdateKeybindFrame Update Resize Mount Control NextOrder BuildDrawer
ConfigFolder BuildFolderTree CheckFolderTree Flush UpdateLayout RecalculateLoadingHeight RecalculateErrorHeight ThemeUpdate CreateThemeManager
Allows Hold View Relist SetAnimations SetSnapping""".split())
SKIP_OPTIONS = set("ShowCustomCursor ThemeSelect Blur Satellites Id OwnCornerRadius Checkbox SidebarCompacted".split())

PUBLIC = "Library Window Tab tabbox tab box Container Toggle Slider Dropdown Input Button Label Stats Palette KeyPicker ColorPicker Controls Settings notification groupbox SaveManager ThemeManager Dialog Loading Image Viewport Video Media Passthrough Piece tip".split()
calls = {}
for name, text in {**src, **addons}.items():
    for owner, call in re.findall(r"^\s*function (\w+)[:.]([A-Z]\w*)\(", text, re.M):
        if owner in PUBLIC:
            calls.setdefault(call, set()).add(f"{owner}:{call}")
    for owner, keys in re.findall(r"^\s*Looks\.Setters\((\w+), \{(.*?)\}", text, re.M):
        for key in re.findall(r"\w+", keys):
            calls.setdefault("Set" + key, set()).add(f"{owner}:Set{key}")
    for call in re.findall(r"^Library\.([A-Z]\w*) = (?:function|Library\.)", text, re.M):  # one under another name
        calls.setdefault(call, set()).add(f"Library:{call}")
options = {}
for name, text in src.items():
    if "10" <= name < "30" and name[:2] not in ("20", "25"):  # those two are read below
        for option in re.findall(r"\b(?:info|buttonInfo|warning|given)\.([A-Z]\w*)", text):
            options.setdefault(option, name)
    for given in re.findall(r"merge\(\{ Type = (.*?) \}, info\)", text):  # an element made of its options
        for option in re.findall(r"(\w+) =", given):
            options.setdefault(option, name)
def defaults(file, name): return re.findall(r"^    (\w+) =", src[file].split(f"local {name} = {{", 1)[1].split("\n}", 1)[0], re.M)
for option in defaults("25_loading.lua", "LoadingDefaults"):
    options.setdefault(option, "25_loading.lua")
window = src["20_window.lua"].split("info = merge({", 1)[1].split("\n    }, info)", 1)[0]
for option in re.findall(r"^        (\w+) =", window, re.M) + re.findall(r"\binfo\.([A-Z]\w*)", src["20_window.lua"]):
    options.setdefault(option, "20_window.lua")

words = set(re.findall(r"\w+", api))
bad = [f"{' '.join(sorted(where))} is not in API.md" for call, where in sorted(calls.items()) if call not in words | SKIP_CALLS]
bad += [f"option {o} ({where}) is not in API.md" for o, where in sorted(options.items()) if o not in words | SKIP_OPTIONS]
OTHER = set("Callback ChangedCallback HttpGet Clicked FormatDisplayValue FormatListValue FormatValue VerifyValue".split())  # options written like a call, and the engine's own
bad += [f"API.md names {c}(), which doesn't exist" for c in sorted(set(re.findall(r"(?<![\w.])([A-Z]\w+)\(", api))) if c not in calls.keys() | OTHER]
# Text like this comes to about 3.7 letters a token.
for name in ("API.md", "README.md"):
    stated = int(re.search(r"in about ([\d,]+) tokens", (root / name).read_text())[1].replace(",", ""))
    if abs(stated * 3.7 / len(api) - 1) > 0.08:
        bad.append(f"{name} says that API.md is {stated} tokens, but it is about {round(len(api) / 370) * 100}")
if bad:
    print("\n".join(bad))
    sys.exit(1)
print(f"API.md names all {len(calls.keys() - SKIP_CALLS)} calls and {len(options.keys() - SKIP_OPTIONS)} options")
