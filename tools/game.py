"""Where the game is."""

import re
import sys
import winreg
from pathlib import Path

APP_ID = "3884860"
PROGRAM = "TheWolfAmongUsRemastered.exe"


def folder() -> Path:
    """The game's folder, by way of Steam's own records."""
    with winreg.OpenKey(winreg.HKEY_CURRENT_USER, r"Software\Valve\Steam") as key:
        steam = Path(winreg.QueryValueEx(key, "SteamPath")[0])
    records = (steam / "steamapps" / "libraryfolders.vdf").read_text(encoding="utf-8")
    for library in re.findall(r'"path"\s+"([^"]+)"', records):
        manifest = Path(library.replace("\\\\", "\\"), "steamapps", f"appmanifest_{APP_ID}.acf")
        if manifest.is_file():
            name = re.findall(r'"installdir"\s+"([^"]+)"', manifest.read_text(encoding="utf-8"))[0]
            return manifest.parent / "common" / str(name)
    sys.exit("Steam has no copy of the game")
