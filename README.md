# Fast Rocket Silo Launch

<img src="artwork/icon.png" alt="Rocket lifting off beside a tool belt with three open pouches" width="112" align="right">

Use **Travel to space platform** with a full inventory. Opening the silo and browsing destinations leave your items in place. Only a confirmed passenger launch sends your backpack contents and ammunition to the silo. You keep your equipped weapons and armor.

[Download v1.0.1](https://github.com/savva9/savva9-FastRocketSiloLaunch-FactorioMod/releases/download/v1.0.1/FastRocketSiloLaunch_1.0.1.zip) · [Changelog](FastRocketSiloLaunch_1.0.1/changelog.txt) · [MIT license](LICENSE)

![Choose a destination while your inventory is still full](screenshots/choose-platform.png)

## Install and fly

1. Install **Factorio 2.1.18 or later in the 2.1 series** with **Space Age**. Place `FastRocketSiloLaunch_1.0.1.zip` in the mods folder, usually `%APPDATA%\Factorio\mods` on Windows. Leave it zipped.
2. Restart Factorio and enable **Fast Rocket Silo Launch**.
3. Unlock space travel and walk up to a silo with a ready rocket and an empty cargo hold. Finish handcrafting and clear your cursor.
4. Open the silo and use **Travel to space platform**. Choose a platform to launch, or close the window to keep working.

The mod uses the native platform selector and leaves personal logistics unchanged. Disable **Keep Space Inventory** before enabling this mod. Its inventory restore behavior conflicts with unloading at launch.

## Where your items go

| At departure | Destination |
| --- | --- |
| Backpack contents, including spare armor and guns | Silo trash slots |
| Loaded ammunition and personal trash | Silo trash slots |
| Equipped guns and armor, including installed equipment | Stay with your character |
| Items that do not fit | Queue at the departure silo |

![Ammunition and backpack items fill the two rows of silo trash slots](screenshots/silo-trash.png)

You can take items from the trash slots yourself or have logistic robots collect them. The queue checks for free space every 30 ticks. For example, if you leave 25 different stacks at a silo with 20 empty slots, five stacks wait until space opens up. The rocket can leave immediately. If you remove the silo, queued items drop at its location.

![Logistic robots carry items from the silo to storage chests](screenshots/robot-collection.png)

## Startup setting

**Two rows of trash slots** is on by default. It gives each Space Age silo 20 slots. Switch it off for 300 slots. The mod leaves other inventory windows unchanged.

**Before switching from 300 slots to 20**, empty slots 21–300 in every silo and save the map. Factorio discards items in removed slots when loading a save. Before disabling the mod, drain all queues and empty any extra slots.

| Two rows enabled (default) | Two rows disabled |
| --- | --- |
| ![Two rows of trash slots enabled in startup settings](screenshots/startup-setting.png) | ![The scrollable 300-slot silo inventory](screenshots/expanded-trash.png) |

## Source and testing

[Launch handling](FastRocketSiloLaunch_1.0.1/control.lua) · [Item transfer](FastRocketSiloLaunch_1.0.1/flight.lua) · [Test instructions](tests/README.md) · [Mod Portal description](Fast%20Rocket%20Silo%20Launch-Description.md)

Tested on Factorio 2.1.28 with Space Age. Includes English, Russian, German, Spanish, French, Japanese, Polish, Brazilian Portuguese, Ukrainian and Simplified Chinese.

Code is licensed under MIT. The thumbnail adapts Factorio graphics by Wube Software Ltd. under the [Factorio terms of service](https://www.factorio.com/terms-of-service). Wube retains rights to the game artwork.
