# Changing the mod

WolfAccess by jeremdo95 (https://github.com/jeremdo95/WolfAmongUsAccess, MIT, `LICENSE.txt`), version 1.3.1, changed by us since. `README.md` is the guide for the player, `CHANGELOG.md` tells what a player notices of the changes.

- `mod\Archives`: the two files with which the game starts it. `mod\WolfAccess`: the mod itself, plain Lua 5.2.
- `mod\speech\WolfAccess.cpp`: the small program that hands the texts to NVDA, speech and braille in one. It is built into `mod\WolfAccess\nvda`, beside NVDA's controller client (NV Access, LGPL 2.1, licence there), whose release is NVDA 2026.3.3.
- Start and shared: `main.lua` (start, log, the one clock), `pause.lua` (Space, the game's own pause, and what waits until it is over), `ask.lua` (asking the game, the words it draws, names), `speech.lua`, `keyboard.lua` with `keys.lua`,
  `settings.lua`, `strings.lua` (all the mod says itself).
- On request, anywhere: `history.lua` (H, what was said before), `status.lua` (I, how things stand).
- Menus and talks: `title.lua`, `menus.lua`, `swift.lua` (pages open without their animation), `talks.lua` (subtitles, notices, title cards, the words after a defeat, the credits), `choices.lua`, `defeat.lua` (Enter on the screen after a defeat).
- What is around: `free.lua` (whether the player can act, and how), `sight.lua` (what can be pointed at), `where.lua` (the clock and the metres), `around.lua` (what there is, and which spots are worth offering and can be reached),
  `names.lua` (what it is called, what can be done with it, whether something of it is new), `list.lua` (the keys that go through it, and what appears), `search.lua` (X), `overview.lua` (F6, what he can do when a
  scene lets go of him, what a close-up shows), `path.lua` (walking there), `use.lua` (using it), `walks.lua` (walks with one way), `carry.lua` (what he carries).
- Fights and choosing a way: `targets.lua` (what there is to hit or take while the time runs), `prompts.lua` (the arrows that are asked for), `mash.lua` (hammering), `places.lua` (where to go, and the arrows without words),
  `pace.lua` (slow motion), `meter.lua` (the meter that runs out).
- Two of a kind: `books.lua` (pages), `cylinder.lua` (the four rings in episode 2).
- Beside the scenes: `describe.lua` says the descriptions at their time; `descriptions.lua` holds them, some 2,300, the maker's work in his English version.

A key that is new goes in `keys.lua`, in `controls` of `strings.lua` and in the guide. What the mod asks of the player at a moment counts as not asked while `WA.paused()`: so it is told anew when the game goes on.

`python tools\mod.py` builds the program with LLVM (in `C:\Program Files\LLVM`) and Visual Studio's libraries, and puts all of it in the game. `python -m pytest` runs the tests, without the game: the mod's Lua on stand-ins for the engine (`tests\engine.lua`), the program beside a
stand-in for NVDA. What they need of Python stands in `pyproject.toml`; those of the speech also build the program. `game.yml` names what is asked of the game: after an update of the game, look first whether it still has all of that.
