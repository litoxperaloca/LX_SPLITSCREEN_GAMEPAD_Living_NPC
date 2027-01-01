<p align="center"><a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC"><img src=".github/img/portada.en.jpg" alt="Living NPC Split. Two families. One screen." width="100%"></a></p>

<p align="center">
  <a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip"><img src=".github/img/b-zip.en.svg" alt="Download ZIP"></a>
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754"><img src=".github/img/b-orig.en.svg" alt="Original mod"></a>
  <a href="#mods"><img src=".github/img/b-todos.en.svg" alt="All LX mods"></a>
</p>

<div align="center">

**English** · [Español](README.es.md) · [Русский](README.ru.md)

`Project Zomboid B42.21+` · `v0.1.0` · `CC0` · [What's new](CHANGELOG.md)

</div>

# LX Living NPC Split-Screen + Gamepad

Split-screen (splitscreen, local couch co-op) and gamepad patch for [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754): 2 to 4 players on one PC, each with their own companions, family, base and windows.

<table>
  <tr>
    <td width="33%" valign="top">Each of you with your own companions, family and base.</td>
    <td width="33%" valign="top">Every window opens on the half of whoever asked for it.</td>
    <td width="33%" valign="top">All on the gamepad: talking, orders, inventory and healing.</td>
  </tr>
</table>

> [!NOTE]
> **Early version.** Not play-tested yet: it was verified outside the game, with its Lua engine, for 1, 2, 3 and 4 players.

<h3><img src=".github/img/t-hace.en.svg" alt="What it does" width="100%"></h3>

- **Your companions are yours.** Crew, family, base, work, trips and healing belong to whoever asks for them. In the original, player 1 answered for everyone.
- **Windows on your own part of the screen.** One per player at the same time: opening yours does not close theirs. If it is bigger than your part, it is trimmed and you move it with the gamepad.
- **Names, gauges, dialogue and calls for help** are drawn for each player, with their own people. The original switched dialogue and calls off when the screen was split.
- **Everything works with a gamepad.** Talking, orders, inventory, work, trips, healing, lists, tabs, typing and dragging.
- **Talking does not stop the game** when there are two or more players.
- **Healing that works in your own games.** The file for online play was always loaded and covered the health system. Quick treatment, the clinic, washing bandages and medics treating the player did nothing, in single player too.
- **Lighter.** With 100 zombies around and 4 companions, what Living NPC spends on every frame went from 30 to about 10 ms on the PC where it was measured, outside the game.
- **No Living NPC file is redistributed.** They are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped and you are told on screen when the game starts.

<h3><img src=".github/img/t-mando.en.svg" alt="On the gamepad" width="100%"></h3>

Open the game’s emote wheel (<kbd>D-pad down</kbd>) and choose **Living NPC**: the people nearby, the same windows as the icons on the left, and what is in front of you.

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

If you die and have an heir, <kbd>Y</kbd> goes on as them. Player 1 can use keyboard and mouse or a gamepad; everyone else needs a gamepad.

<h3><img src=".github/img/t-instalar.en.svg" alt="Installing" width="100%"></h3>

**Needs:** [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204), [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853).<br>
**Optional:** [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit).

1. **Get the ZIP.** It is not on Steam yet: [download it here](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip), unzip it and copy the folder to your mods, as explained below. On Steam, subscribe to [Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754), [Bandits](https://steamcommunity.com/sharedfiles/filedetails/?id=3268487204) and [ZombieBuddy](https://steamcommunity.com/sharedfiles/filedetails/?id=3619862853).
2. **Put LX below.** Under **Mods** in the main menu, enable them all and keep this one after Living NPC, Bandits and ZombieBuddy. `mod.info` already declares it. Enabling it once covers every player. Saves keep their own list: change it there too.
3. **Say yes to ZombieBuddy.** The first time, it may ask whether to load the Java part of Living NPC. That is normal. This mod has no Java part.

<details>
<summary><b>Installing by hand</b></summary>

1. Download [the ZIP](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/archive/refs/heads/main.zip) and unzip it.
2. Rename the folder `LX_SPLITSCREEN_GAMEPAD_Living_NPC-main` to `LX_SPLITSCREEN_GAMEPAD_Living_NPC` and copy it into your mods folder:
   - Windows: `C:\Users\<you>\Zomboid\mods\`
   - Linux: `~/Zomboid/mods/`
   - macOS: `~/Library/Application Support/Zomboid/mods/`
3. The result must be `...\Zomboid\mods\LX_SPLITSCREEN_GAMEPAD_Living_NPC\42\mod.info`. Start the game, open **Mods** and enable it.

</details>

<h3><img src=".github/img/t-opciones.en.svg" alt="Options" width="100%"></h3>

Under **Options → MODS → LX Living NPC**:

- Whether conversations pause the game in split-screen. Off by default.
- Whether the first windows show what each button does. On by default.

### Notes

- Made for Living NPC 2.3.1 and Bandits 42.22.
- For bandits to take every player into account too, add [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit).

### Known limits

- With 3 or 4 players at 1280x720, each part is 640x360. Large windows do not fit whole: they are trimmed and you scroll through them. At 1920x1080 they fit better.
- The quick wheel for talking to someone needs 400 pixels in height. With less, the same choices come in a normal menu.
- One group meal at a time, whoever calls it.
- Living NPC only comes in English and Korean.
- Not tested online, nor together with the Living NPC add-ons (Appearance Lab, Rehabilitation, Tactical Command).

<a name="mods"></a>

<h3><img src=".github/img/t-suite.en.svg" alt="More mods for two" width="100%"></h3>

**Mods ask for “the player”. Player 1 always answers.** Split-screen is the mode that carries the most bugs in stable B42, and the mods worth playing with are built for singleplayer or online. On a gamepad it is worse: the new aiming will not even let you shoot a zombie on the ground. The LX mods close that gap. Each one stands alone: install only what you need.

<p align="center">
<a href="https://github.com/litoxperaloca/LX_SplitAim"><img src=".github/img/m-split-aim.jpg" alt="Split Aim. Hit the one crawling at your feet again." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BanditsSplit"><img src=".github/img/m-bandits-split.jpg" alt="Bandits Split. Bandits finally know there are two of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad"><img src=".github/img/m-extraction.jpg" alt="Extraction Mode. Two go in. Two come out." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TaxiDriver"><img src=".github/img/m-taxi-driver.jpg" alt="Taxi Driver. Call a cab in the middle of the apocalypse." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS"><img src=".github/img/m-juan-de-los-muertos.jpg" alt="Juan de los Muertos. We kill your loved ones. How may I help you?" width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_ALifeSplit"><img src=".github/img/m-a-life-split.jpg" alt="A-Life Split. NPCs see both of you. And act on it." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_CoopFixes"><img src=".github/img/m-coop-fixes.jpg" alt="Co-op Fixes. The one to install first." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HeliPackSplit"><img src=".github/img/m-heli-pack.jpg" alt="Heli Pack Split. Player 2 gets to fly too." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE"><img src=".github/img/m-joyride.jpg" alt="Joyride Split. One drives. The other shoots from the roof." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand"><img src=".github/img/m-companion-command.jpg" alt="Companion Command. A squad for each of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING"><img src=".github/img/m-quick-build.jpg" alt="Quick Build. Build without opening the giant window." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE"><img src=".github/img/m-starter-kit.jpg" alt="Starter Kit. Shotgun, machete and backpack from minute one." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE"><img src=".github/img/m-skills-boost.jpg" alt="Skills Boost. Start fighting, not grinding." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NextGenNPCSplit"><img src=".github/img/m-nextgen-npc.jpg" alt="NextGen NPC Split. Amy cooks for both of you." width="15%"></a>
<img src=".github/img/m-living-npc-aca.jpg" alt="Living NPC Split. Two families. One screen." width="15%">
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend"><img src=".github/img/m-revive-friend.jpg" alt="Revive Friend Split. One button to get your friend back up." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo"><img src=".github/img/m-yo-te-llevo.jpg" alt="Yo Te Llevo Split. Leg wound? Get on my shoulder." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL"><img src=".github/img/m-last-hospital.jpg" alt="Last Hospital Split. One story, told to both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me"><img src=".github/img/m-stay-with-me.jpg" alt="Stay With Me Split. She stays with both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod"><img src=".github/img/m-girlfriend.jpg" alt="Girlfriend Mod Split. One partner each. Nobody shares." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_TheodoreSplit"><img src=".github/img/m-theodore.jpg" alt="Theodore Split. Your son finally sees both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_NPCBasesSplit"><img src=".github/img/m-npc-bases.jpg" alt="NPC Bases Split. The map keeps filling up as you travel." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_HydeCoSplit"><img src=".github/img/m-underground.jpg" alt="Knox Underground Split. Go down together. One mask each." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER"><img src=".github/img/m-texture-optimizer.jpg" alt="Texture Optimizer. A car shows up and the screen doesn’t freeze." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_GunworksSplit"><img src=".github/img/m-gunworks.jpg" alt="Gunworks Split. The grenade lands where you aim." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_LifestyleSplit"><img src=".github/img/m-lifestyle.jpg" alt="Lifestyle Split. Dance together. The world already ended." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_RasBodySplit"><img src=".github/img/m-ras-body.jpg" alt="ra’s Body Split. Player 2 comes back just as you left them." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp"><img src=".github/img/m-bandits-vehicles.jpg" alt="Bandits Vehicles Split. They come by car. And now for both of you." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs"><img src=".github/img/m-low-pc.jpg" alt="Better Performance. Don’t let the body pile slow you down." width="15%"></a>
<a href="https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE"><img src=".github/img/m-split-performance.jpg" alt="Split-Screen Performance. The game paints everything twice. This mod spreads it out." width="15%"></a>
</p>

<details>
<summary><b>What each one does</b></summary>

- [LX Split Aim](https://github.com/litoxperaloca/LX_SplitAim). Hit the one crawling at your feet again.
- [LX Bandits Split-Screen Fix](https://github.com/litoxperaloca/LX_BanditsSplit). Bandits finally know there are two of you.
- [LX Extraction Mode Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_Extraction_mode_Splitscreen_gamepad). Two go in. Two come out.
- [LX Taxi Driver](https://github.com/litoxperaloca/LX_TaxiDriver). Call a cab in the middle of the apocalypse.
- [LX Juan de los Muertos](https://github.com/litoxperaloca/LX_JUAN_DE_LOS_MUERTOS). We kill your loved ones. How may I help you?
- [LX A-Life Split-Screen Fix](https://github.com/litoxperaloca/LX_ALifeSplit). NPCs see both of you. And act on it.
- [LX Coop Fixes](https://github.com/litoxperaloca/LX_CoopFixes). The one to install first.
- [LX Heli Pack Split-Screen Fix](https://github.com/litoxperaloca/LX_HeliPackSplit). Player 2 gets to fly too.
- [LX Joyride Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_JOYRIDE). One drives. The other shoots from the roof.
- [LX Companion Command Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_CompanionCommand). A squad for each of you.
- [LX Split-Screen Quick Build](https://github.com/litoxperaloca/LX_SPLITSCREEN_CONTEXTMENU_BUILDING). Build without opening the giant window.
- [LX Split-Screen Welcome Package](https://github.com/litoxperaloca/LX_SPLITSCREEN_WELCOME_PACKAGE). Shotgun, machete and backpack from minute one.
- [LX Split-Screen Skills Boost](https://github.com/litoxperaloca/LX_SPLITSCREEN_SKILLS_IMPROVE). Start fighting, not grinding.
- [LX NextGen NPC Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_NextGenNPCSplit). Amy cooks for both of you.
- [LX Revive Friend Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_ReviveFriend). One button to get your friend back up.
- [LX Yo Te Llevo Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_YoTeLlevo). Leg wound? Get on my shoulder.
- [LX Last Hospital Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_LAST_HOSPITAL). One story, told to both of you.
- [LX Stay With Me Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Stay-With-Me). She stays with both of you.
- [LX Girlfriend Mod Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_GirlfriendMod). One partner each. Nobody shares.
- [LX Theodore Split-Screen Fix](https://github.com/litoxperaloca/LX_TheodoreSplit). Your son finally sees both of you.
- [LX NPC Bases Split-Screen Fix](https://github.com/litoxperaloca/LX_NPCBasesSplit). The map keeps filling up as you travel.
- [LX HydeCo Underground Split-Screen Fix](https://github.com/litoxperaloca/LX_HydeCoSplit). Go down together. One mask each.
- [LX Split-Screen Texture Optimizer](https://github.com/litoxperaloca/LX_SPLITSCREEN_TEXTURE_OPTIMIZER). A car shows up and the screen doesn’t freeze.
- [LX Gunworks Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_GunworksSplit). The grenade lands where you aim.
- [LX Lifestyle Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_LifestyleSplit). Dance together. The world already ended.
- [LX ra's Body Mod Split-Screen Fix](https://github.com/litoxperaloca/LX_RasBodySplit). Player 2 comes back just as you left them.
- [LX Bandits Vehicles Split-Screen + Gamepad](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_BanditsVehiclesExp). They come by car. And now for both of you.
- [LX Better Performance on Low PCs](https://github.com/litoxperaloca/LX_BetterPerformanceOnLowPCs). Don’t let the body pile slow you down.
- [LX Split-Screen Performance](https://github.com/litoxperaloca/LX_SPLITSCREEN_PERFORMANCE). The game paints everything twice. This mod spreads it out.

</details>

Found a bug? [Tell me here](https://github.com/litoxperaloca/LX_SPLITSCREEN_GAMEPAD_Living_NPC/issues) and attach the end of your `console.txt` file.

If these mods made your co-op run work, you can buy me a coffee.

<a href="https://ko-fi.com/T2O829VMQJ"><img src=".github/img/b-cafe.en.svg" alt="Buy me a coffee"></a>

### Credits

[Living NPC](https://steamcommunity.com/sharedfiles/filedetails/?id=3820700754) belongs to its authors. This patch does not include their files and does nothing without them: subscribe to the original and leave your vote there.

### License

**CC0 1.0 Universal**, public domain. Do whatever you want with it: copy it, change it, put it in a modpack, publish it, sell it. No permission needed, no credit required (though it is always welcome). See [`LICENSE`](LICENSE).

How it is built, for anyone reading the code: [in Spanish](README.es.md).

<p align="center"><sub>Mods made by <a href="https://github.com/litoxperaloca">litoxperaloca</a>, not affiliated with The Indie Stone. Project Zomboid is theirs, and each original mod belongs to its author.</sub></p>
