<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `v0.1.0` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Living NPC Split-Screen + Gamepad

Split-screen (splitscreen, local couch co-op) and gamepad patch for [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), on Project Zomboid Build 42: 2 to 4 players, one PC, a controller each.

Living NPC is made for one player with a mouse. In split-screen everything answered for player 1: windows, menus, names and companions. Here each player has their own.

> [!NOTE]
> **Early version.** Tested outside the game so far, with 1, 2, 3 and 4 players. If something breaks, tell me in which window.

## What it does

- **Your companions are yours.** Crew, family, base, work, trips and healing belong to whoever asks for them.
- **Windows on your own part of the screen.** One per player at the same time: opening yours does not close theirs. If a window is bigger than your part, it is trimmed and you move it with the controller.
- **Names, gauges, dialogue and calls for help** are drawn for each player, with their own companions.
- **Everything works with a controller.** Talking, orders, inventory, work, trips, healing, lists, tabs, typing and dragging.
- **Talking does not stop the game** when there are two or more players. You can change that in **Options → MODS**.
- **Lighter.** With 100 zombies around, the work on every frame drops from 10 ms to about 0.5 ms in our measurements, and the worst frame from more than 10 ms to about 5 ms.
- **Healing works in your own games.** The file for online play was always loaded and replaced the health system, so quick treatment, the clinic, washing bandages and medics healing the player did nothing.
- **Nothing of Living NPC is redistributed.** Its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped and you are told on screen when the game starts.

## Controller

Open the game’s gesture wheel (<kbd>D-pad down</kbd>) and choose **Living NPC**: the people nearby, the same windows as the icons on the left, and what is in front of you.

| Button | In a window |
|---|---|
| <kbd>D-pad</kbd> | Jump to the next thing |
| <kbd>Right stick</kbd> | Move the pointer freely |
| <kbd>A</kbd> | Choose; hold it to drag |
| <kbd>B</kbd> | Back or close |
| <kbd>X</kbd> | Options (right click) |
| <kbd>Y</kbd> | Pick several (Ctrl + click) |
| <kbd>LB</kbd> <kbd>RB</kbd> | Previous and next tab |
| <kbd>LT</kbd> <kbd>RT</kbd> | Scroll |

If you die and have an heir, <kbd>Y</kbd> goes on as them.

Player 1 can use keyboard and mouse or a controller; everyone else needs a controller.

## Installing

**Needs:** [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits2](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853). With two or more players, also use [LX_BanditsSplit](https://github.com/litoxperaloca/LX_BanditsSplit), which does the same for Bandits2.

1. Copy the folder to `C:\Users\<you>\Zomboid\mods\` (Linux: `~/Zomboid/mods/`, macOS: `~/Library/Application Support/Zomboid/mods/`).
2. Under **Mods** in the main menu, enable them all and keep this one after Living NPC. Saves keep their own list: change it there too.

Made for Living NPC 2.3.1. It has no Java part of its own.

## Known limits

- With 3 or 4 players at 1280x720 each part is 640x360. Large windows do not fit whole: they are trimmed and you scroll through them. At 1920x1080 they fit better.
- The quick wheel for talking to someone needs 400 pixels in height. With less, the same choices come in a normal menu.
- One group meal at a time, called by either player.
- The original only comes in English and Korean.
- Online play is not tested.

## License

CC0 1.0, public domain. Living NPC belongs to its authors: ask them before using their files.
