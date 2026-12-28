#!/usr/bin/env python3
"""Is API.md complete? Every public call and option in src/ and addons/ has to be named in it, and every call it
names has to exist. Run by tools/build.sh, so an addition that isn't written down stops the build."""
import re, sys, pathlib

root = pathlib.Path(__file__).resolve().parent.parent
api = (root / "API.md").read_text()
src = {f.name: f.read_text() for f in sorted((root / "src").glob("*.lua"))}
addons = {f.stem: f.read_text() for f in sorted((root / "addons").glob("*.lua"))}

# Kept so that older scripts run, or for the library itself; nothing a new script should use.
SKIP_CALLS = set("""SetLanguage T SetCursor Log ShowSetup UpdateDependencyBoxes UpdateKeybindFrame Update Resize Mount Control NextOrder BuildDrawer
ConfigFolder BuildFolderTree CheckFolderTree Flush UpdateLayout RecalculateLoadingHeight RecalculateErrorHeight ThemeUpdate CreateThemeManager
Allows Arrange Dress Hold View Relist SetAnimations SetSnapping""".split())
SKIP_OPTIONS = set("ShowCustomCursor ThemeSelect Blur Satellites Icon IconName OwnCornerRadius Checkbox SidebarCompacted".split())

PUBLIC = "Library Window Tab tabbox tab box Container element Toggle Slider Dropdown Input Button Label Stats Palette KeyPicker ColorPicker Controls Settings notification groupbox SaveManager ThemeManager Extras Dialog Loading Watermark Sub Image Viewport Video Media Passthrough Piece tip".split()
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
for name, text in {**src, "Extras": addons.get("Extras", "")}.items():
    if name == "Extras" or name[:2] in ("10", "11", "12", "13", "14", "15", "16", "17") or name.startswith("19"):
        for option in re.findall(r"\b(?:info|buttonInfo|warning)\.([A-Z]\w*)", text):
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
if bad:
    print("\n".join(bad))
    sys.exit(1)
print(f"API.md names all {len(calls.keys() - SKIP_CALLS)} calls and {len(options.keys() - SKIP_OPTIONS)} options")
