"""Putting the mod in the game: no Lua of an older version stays, and nothing else is touched."""

from pathlib import Path

import mod


def test_a_new_version_goes_in_and_the_old_one_out(tmp_path: Path) -> None:
    kept = tmp_path / "WolfAccess" / "settings.txt"
    mod.put(tmp_path, {"WolfAccess/main.lua": b"old", "WolfAccess/pad.lua": b"old"})
    kept.write_text("slow on")
    (tmp_path / "Archives").mkdir()
    (tmp_path / "Archives" / "_resdesc_50_Menu.lua").write_text("the game's")
    mod.put(tmp_path, {"WolfAccess/main.lua": b"new", "Archives/WolfAccess/Range.lua": b"new"})
    assert {p.relative_to(tmp_path).as_posix() for p in tmp_path.rglob("*") if p.is_file()} == {
        "WolfAccess/main.lua",
        "WolfAccess/settings.txt",
        "Archives/WolfAccess/Range.lua",
        "Archives/_resdesc_50_Menu.lua",
    }
    assert (tmp_path / "WolfAccess" / "main.lua").read_bytes() == b"new"


def test_a_program_that_runs_is_left_alone_when_it_is_the_same(tmp_path: Path) -> None:
    program = {"WolfAccess/nvda/WolfAccess.exe": b"program"}
    mod.put(tmp_path, program)
    (tmp_path / "WolfAccess" / "nvda" / "WolfAccess.exe").chmod(0o444)  # as a running one cannot be written
    mod.put(tmp_path, program)
