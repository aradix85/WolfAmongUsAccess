r"""Build the mod's small program, WolfAccess.exe, which hands texts to NVDA. `mod.py` does it by itself.

LLVM's compiler finds Visual Studio's libraries without its environment, so a build is one call. The program holds its
own libraries and needs nothing beside NVDA's controller client.
"""

import subprocess
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
LLVM = Path(r"C:\Program Files\LLVM\bin")
SOURCE = BASE / "mod" / "speech" / "WolfAccess.cpp"
PROGRAM = BASE / "mod" / "WolfAccess" / "nvda" / "WolfAccess.exe"  # out of git
FLAGS = "/nologo /std:c++20 /O1 /MT /EHsc /W4 /WX /permissive- /utf-8 /DUNICODE /DNOMINMAX".split()


def compiled(source: Path, target: Path, objects: Path, *link: str) -> None:
    places = (f"/Fe:{target}", f"/Fo:{objects / source.stem}.obj")
    subprocess.run(
        [str(LLVM / "clang-cl.exe"), *FLAGS, str(source), *places, "-fuse-ld=lld", "/link", *link], check=True
    )


def program(target: Path, objects: Path) -> None:
    compiled(SOURCE, target, objects, "/SUBSYSTEM:WINDOWS", "/Brepro")  # the same source gives the same file
