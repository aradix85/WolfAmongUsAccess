# WolfAccess, with NVDA and the keyboard

Play The Wolf Among Us Remastered (Steam) with NVDA, in speech and braille, and only the keyboard. The mod reads the menus and the talks, tells what is around Bigby and walks him there, leads you through the fights and describes the scenes: all five episodes and the five deleted scenes.

This is a version of [WolfAccess 1.3.1 by jeremdo95](https://github.com/jeremdo95/WolfAmongUsAccess), changed by aradix85. It goes in the place of his: the two use the same files, so you can have only one of them. His also has other languages, other screen readers and the controller; this one has English, NVDA and the keyboard. The changelog, beside this file, tells what else is different.

## What you need

- The Wolf Among Us Remastered on Steam, in English. The language stands in the game's settings: Audio/Video, Display Language.
- NVDA 2026.3 or later.
- The zip of this mod, from [the latest release](https://github.com/aradix85/WolfAmongUsAccess/releases/latest). Take the one called WolfAccess, not Source code: that lacks the program that speaks.

## Installing

1. Close the game. If you have the version of jeremdo95, take that out first: see Taking it out, below.
2. Unpack the zip in a folder of its own, not in the folder of the game.
3. Open the folder of the game. In Steam: the menu of the game, Manage, Browse local files. Most often it is C:\Program Files (x86)\Steam\steamapps\common\The Wolf Among Us Remastered.
4. Copy the folders Archives and WolfAccess from the zip to the folder of the game. The game has a folder Archives too: Windows puts the files together, and no file of the game is replaced.

For a newer version of this mod, close the game, do steps 2 to 4 again and let Windows replace the files. Your settings stay.

## Starting

Start the game from Steam. After a few seconds you hear "WolfAccess loaded. The title screen comes in some twenty seconds." Until then the game shows only logos: wait for "The Wolf Among Us. Enter to begin." After Enter it connects and loads for some ten seconds more.

The first time, the game then offers you a Telltale account. You do not need one to play: go down to Maybe later and press Enter. All it brings, by the page on Steam, is that The Wolf Among Us 2 will know the choices you make here, and there you can also set them by hand.

Two settings of the game can help:

- Settings, Audio/Video, Display Subtitles. In English the subtitles are off, and then you hear only the voices. With subtitles on, NVDA reads every line too.
- Settings, Gameplay, QTE Tap Assist. With this on, one press of Q is enough where you would have to press it again and again.

For who reads braille, two things about NVDA:

- A text leaves the display after some seconds. To keep it there until the next one comes: NVDA's settings, Braille, Show messages, Show indefinitely.
- Leave NVDA's speech on. The mod waits until a text was spoken before the next one comes on the display, and without speech they chase each other.

## Keys

In the menus:

- Arrows: choose. In the settings, left and right change a value.
- Enter: take it. Escape: go back.
- Page Up and Page Down: a whole page further, in long lists.
- X and Y: what the page says they do, such as Y to delete a save file.

When Bigby can move:

- Page Down and Page Up: the next and the previous thing around him, nearest first.
- Home: the chosen thing again, with where it is now.
- Enter: use it. If it is further away, he walks there first.
- 1 to 4: when there is more to do with it, each has a number.
- Backspace: only walk there. In a close-up: leave it. When there is only one way to go: walk it.
- X: go to the nearest thing that still has something new.
- F6: all there is around him, in groups.
- Arrows, or W, A, S and D: walk by yourself, with Shift faster. This also breaks off a walk that the mod began.

In a talk:

- 1 to 4: give that answer.
- Up and down arrow: go through the answers. Enter: give the one you are at.

In a fight:

- Arrows, or W, A, S and D: the direction that you hear.
- Q, again and again: when you hear "Press Q fast!"
- Enter: hit or take the one thing there is. When there are more, each has a number.

Anywhere:

- Space: pause the story, in a fight too. Space again goes on. Until then no other key of the game works.
- Escape: the menu of the game, with the settings and the way out.
- H: what was said before, one text further back with each press. Shift+H: forward again.
- Home or F6: what there is to choose once more, in a menu, a talk or a fight.
- I: how things stand: the episode, where Bigby is walking to, and what he carries. Not in the main menu.
- F2: the names of speakers on or off, for the subtitles.
- F3: the descriptions on or off.
- F5: slow motion in fights on or off.

The last three are remembered. The game's own page Controls, in the settings, has the same keys: go through them with the up and down arrow.

## Looking around

When Bigby can move, you hear "Bigby can move.", the first time in a scene with how much there is around him. Then go through it with Page Down. An example: Desk, 3 o'clock, 3 meters, 1 of 6. 1 Talk To, 2 Look At.

- The clock goes from the way Bigby faces: 12 is straight ahead, 3 is to his right.
- "nothing new" means that you have seen all there is about it. "out of reach" means that he cannot get there now.
- Some things in the list are places to walk into: "way on", or a name such as elevator or stairs up. There is nothing to do with them but go there. Something happens then, and often the story goes on: look around first, and take one of these when nothing else is left.
- X searches the room for you, a thing with each press, and says what is left after the last one. It leaves alone what is out of reach, and what lies behind a place to walk into.
- What appears or opens is told by itself, such as "New: Door".
- A close-up shows a few things from nearby, and you go through them in the same way. "Backspace to leave." is said when you can.
- Sometimes there is only one way to go. You hear which arrow to hold, and whether Backspace walks it for you.

The game gives hints of its own about the mouse and its icons. You do not need the mouse: the keys above do all of that.

## Talks and choices

- You hear how many answers there are, and what they are once nobody speaks any more. Home says them at once.
- What you asked before is said with it. There is no time limit: to be silent is an answer of its own, "say nothing".
- When you choose where to go, you hear the places, each with its arrow. Press that arrow, and then Enter.

## Fights

- Everything goes slower as long as there is something to answer. F5 turns that off.
- Now and then there is a choice in the middle of the action, such as two doors, or left and right. You have a few seconds.
- If Bigby dies, you hear Game Over. A few seconds later Enter takes him back to the last checkpoint.

## When something is wrong

- You hear nothing at all, or no title screen after half a minute: the game has to be the window in front. Go to it with Alt+Tab.
- Still nothing: check that NVDA is not in sleep mode for this game (NVDA+Shift+S, or NVDA+Shift+Z with the laptop layout). Then look whether the folder WolfAccess stands beside TheWolfAmongUsRemastered.exe, and in the folder Archives another folder WolfAccess and the file _resdesc_50_WolfAccess.lua.
- The small program WolfAccess.exe runs along with the game and speaks for it. Do not end it by hand: the game stops with it. When wolfaccess.log says that it does not start, Windows or a virus scanner may have stopped it.
- Something fell silent after an update of the game, or since you have another mod: this mod may need an update too.
- Otherwise, [open an issue](https://github.com/aradix85/WolfAmongUsAccess/issues). Say what you did and what you expected, and add the files wolfaccess.log and nvda\nvda.log from the folder WolfAccess. They hold what the mod said and what went wrong. The mod sends nothing by itself.

## Taking it out

1. Close the game.
2. In the folder of the game, delete the folder WolfAccess.
3. In the folder Archives, delete the folder WolfAccess and the file _resdesc_50_WolfAccess.lua. Leave the rest: that is the game.

This works for the version of jeremdo95 as well.

## Credits

- jeremdo95 made WolfAccess and wrote the descriptions. MIT License, see LICENSE.txt.
- His mod follows TWDAccess by Kongster90, for The Walking Dead.
- aradix85 made this version, with the help of AI (Claude).
- NVDA's controller client is by NV Access, under the LGPL 2.1, and unchanged. Its licence lies beside it, in WolfAccess\nvda; its source is [in NVDA, release 2026.3.3](https://github.com/nvaccess/nvda/tree/release-2026.3.3/nvdaHelper/client).
- The Wolf Among Us belongs to its owners. The mod holds no files of the game.
