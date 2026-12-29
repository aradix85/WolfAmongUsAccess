r"""Put the mod in the game: python tools\mod.py

Builds the program that speaks when its source is newer, and copies the folders Archives and WolfAccess of `mod`. A Lua
file that the mod no longer has goes out of the game; the mod's own settings and logs stay. A running game takes a
change of the Lua in at the next change of scene. The program can only be replaced while the game is closed.
"""

import sys
import tempfile
from pathlib import Path

import build
import game

MOD = Path(__file__).resolve().parent.parent / "mod"


def files() -> dict[str, bytes]:
    """Everything of the mod that the game gets, by its place there."""
    found = (path for part in ("Archives", "WolfAccess") for path in (MOD / part).rglob("*") if path.is_file())
    return {path.relative_to(MOD).as_posix(): path.read_bytes() for path in found}


def put(folder: Path, files: dict[str, bytes]) -> None:
    """These files in the game's folder, and no other Lua of the mod."""
    old = {*(folder / "WolfAccess").rglob("*.lua"), *(folder / "Archives" / "WolfAccess").glob("*.lua")}
    for path in old - {folder / name for name in files}:
        path.unlink()
    for name, content in files.items():
        path = folder / name
        if not path.is_file() or path.read_bytes() != content:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)


def main() -> None:
    if sys.argv[1:]:
        sys.exit(__doc__)
    if not build.PROGRAM.is_file() or build.PROGRAM.stat().st_mtime < build.SOURCE.stat().st_mtime:
        with tempfile.TemporaryDirectory() as objects:
            build.program(build.PROGRAM, Path(objects))
    found = files()
    put(game.folder(), found)
    print(f"{len(found)} files")


if __name__ == "__main__":
    main()
