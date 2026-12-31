![Zed Weapons banner](https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/banner.png)

Sixteen real-world weapons and zombie-game throwables for GameSpice games: pistols, an Uzi, two assault rifles, a tactical SMG, shotguns, a hunting rifle, a machine gun, two launchers, a flamethrower, a molotov, a pipe bomb and a bile jar. It adds to zee-gs-weapons rather than replacing it, and every number below is a default read straight from the pack's data that a game or server can change without touching the pack.

<!-- gen_readme:toc -->
**Contents**

- [Weapons](#weapons)
- [Download / Getting started](#download--getting-started)
- [What's in it](#whats-in-it)
- [Using it](#using-it)
- [Requirements](#requirements)
- [Running it](#running-it)
- [Quality and ongoing improvement](#quality-and-ongoing-improvement)
- [Documentation](#documentation)
- [Status](#status)
- [Credits](#credits)
- Weapon pages: [Service Pistol](docs/weapons/service_pistol.md), [Silenced Pistol](docs/weapons/silenced_pistol.md), [Uzi](docs/weapons/uzi.md), [Assault Carbine](docs/weapons/assault_carbine.md), [AK Rifle](docs/weapons/ak_rifle.md), [Tactical SMG](docs/weapons/tactical_smg.md), [Pump Shotgun](docs/weapons/pump_shotgun.md), [Sawed-Off](docs/weapons/sawed_off.md), [Hunting Rifle](docs/weapons/hunting_rifle.md), [Machine Gun](docs/weapons/machine_gun.md), [Grenade Launcher](docs/weapons/grenade_launcher.md), [Rocket Launcher](docs/weapons/rocket_launcher.md), [Flamethrower](docs/weapons/flamethrower.md), [Molotov](docs/weapons/molotov.md), [Pipe Bomb](docs/weapons/pipe_bomb.md), [Bile Jar](docs/weapons/bile_jar.md)
- [History](docs/history.md)
<!-- /gen_readme:toc -->

### In GameSpice and Fatal Contact

- **GameSpice:** the pack is published to the Workshop as `gamemann/zed-gs-weapons`, beside `gamemann/zee-gs-weapons`, which it needs. A server lists both in its pack overlay, so players get them with the server and there is nothing to install. The weapons appear in the spawn menu under Sidearms, Primary, Heavy and Thrown.
- **Fatal Contact:** FC's own weapons are [fc-weapons](https://github.com/zees-games/fc-weapons). An FC server can add this pack and zee-gs-weapons to its overlay for extra weapons.
- **Your own Godot game:** link `addons/zed_weapons` beside `addons/zee_weapons` and call `ZedWeaponPack.install()`, as in [Using it](#using-it). Server owners retune any weapon in `cfg/addon/zed_weapons/weapon/<id>.yml`.

The weapons extend [zee-gs-weapons](https://github.com/zees-games/zee-gs-weapons) with a real-world look. Made for [game-zombie-zone](https://github.com/zees-games/game-zombie-zone). Any game that uses zee-gs-weapons can carry both packs at once. It is part of the [**GameSpice collection**](https://gamespice.net) for Godot 4.

The pack has its own test suite, but little of it has been in front of real players. Please report anything you run into.

![the whole pack](https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/rack.png)

| Slot | Weapons |
| --- | --- |
| 2 Sidearm | Service Pistol, Silenced Pistol, Uzi |
| 3 Primary | Assault Carbine, AK Rifle, Tactical SMG, Pump Shotgun, Sawed-Off, Hunting Rifle |
| 4 Heavy | Machine Gun, Grenade Launcher, Rocket Launcher, Flamethrower |
| 5 Thrown | Molotov, Pipe Bomb, Bile Jar |

The guns share zee-gs-weapons' ammunition, so a box of ammo fills both packs' guns. The flamethrower has its own fuel tank and no reload. Throwables are one each.

The assault carbine is a high-detail gun (`assets/hq/`, about 13k triangles). It has sockets for six attachments, listed by `ZedWeaponPack.attachments()`: red dot, 4x scope, suppressor, foregrip, laser sight and extended magazine.

What a throwable does when it lands is up to the game, because gs-weapon spawns nothing itself. Each one carries a tag (`molotov`, `pipe_bomb`, `bile`), and the flamethrower is tagged `incendiary`. In game-zombie-zone a molotov starts a fire, a pipe bomb beeps, draws the horde and goes off, and a bile jar pulls nearby zombies to where it broke.

<!-- gen_readme:summary -->
## Weapons

Each weapon has its own page with full specifications, screenshots and animations.

| | Weapon | Class | Damage | Fire rate |
| --- | --- | --- | --- | --- |
| <a href="docs/weapons/service_pistol.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/service_pistol_thumb.webp" width="160" alt="Service Pistol"></a> | [Service Pistol](docs/weapons/service_pistol.md) | Pistol | 28 | one shot every 0.16 s |
| <a href="docs/weapons/silenced_pistol.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/silenced_pistol_thumb.webp" width="160" alt="Silenced Pistol"></a> | [Silenced Pistol](docs/weapons/silenced_pistol.md) | Pistol | 24 | one shot every 0.16 s |
| <a href="docs/weapons/uzi.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/uzi_thumb.webp" width="160" alt="Uzi"></a> | [Uzi](docs/weapons/uzi.md) | SMG | 14 | 960 rpm |
| <a href="docs/weapons/assault_carbine.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/assault_carbine_thumb.webp" width="160" alt="Assault Carbine"></a> | [Assault Carbine](docs/weapons/assault_carbine.md) | Assault rifle | 26 | 768 rpm |
| <a href="docs/weapons/ak_rifle.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/ak_rifle_thumb.webp" width="160" alt="AK Rifle"></a> | [AK Rifle](docs/weapons/ak_rifle.md) | Assault rifle | 32 | 640 rpm |
| <a href="docs/weapons/tactical_smg.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/tactical_smg_thumb.webp" width="160" alt="Tactical SMG"></a> | [Tactical SMG](docs/weapons/tactical_smg.md) | SMG | 19 | 768 rpm |
| <a href="docs/weapons/pump_shotgun.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/pump_shotgun_thumb.webp" width="160" alt="Pump Shotgun"></a> | [Pump Shotgun](docs/weapons/pump_shotgun.md) | Shotgun | 14 x 10 | one shot every 0.86 s |
| <a href="docs/weapons/sawed_off.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/sawed_off_thumb.webp" width="160" alt="Sawed-Off"></a> | [Sawed-Off](docs/weapons/sawed_off.md) | Shotgun | 12 x 14 | one shot every 0.25 s |
| <a href="docs/weapons/hunting_rifle.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/hunting_rifle_thumb.webp" width="160" alt="Hunting Rifle"></a> | [Hunting Rifle](docs/weapons/hunting_rifle.md) | Rifle | 90 | one shot every 1 s |
| <a href="docs/weapons/machine_gun.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/machine_gun_thumb.webp" width="160" alt="Machine Gun"></a> | [Machine Gun](docs/weapons/machine_gun.md) | Heavy | 22 | 768 rpm |
| <a href="docs/weapons/grenade_launcher.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/grenade_launcher_thumb.webp" width="160" alt="Grenade Launcher"></a> | [Grenade Launcher](docs/weapons/grenade_launcher.md) | Launcher | 30 | one shot every 1 s |
| <a href="docs/weapons/rocket_launcher.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/rocket_launcher_thumb.webp" width="160" alt="Rocket Launcher"></a> | [Rocket Launcher](docs/weapons/rocket_launcher.md) | Launcher | 60 | one shot every 1.5 s |
| <a href="docs/weapons/flamethrower.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/flamethrower_thumb.webp" width="160" alt="Flamethrower"></a> | [Flamethrower](docs/weapons/flamethrower.md) | Heavy | 5 x 4 | 640 rpm |
| <a href="docs/weapons/molotov.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/molotov_thumb.webp" width="160" alt="Molotov"></a> | [Molotov](docs/weapons/molotov.md) | Thrown | - | one throw every 1 s |
| <a href="docs/weapons/pipe_bomb.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/pipe_bomb_thumb.webp" width="160" alt="Pipe Bomb"></a> | [Pipe Bomb](docs/weapons/pipe_bomb.md) | Thrown | 300 splash | one throw every 1 s |
| <a href="docs/weapons/bile_jar.md"><img src="https://raw.githubusercontent.com/zees-games/zed-gs-weapons/main/docs/img/bile_jar_thumb.webp" width="160" alt="Bile Jar"></a> | [Bile Jar](docs/weapons/bile_jar.md) | Thrown | - | one throw every 1 s |

*Rates are the time between shots and ignore reloading; rpm is the cyclic rate of an automatic weapon.*
<!-- /gen_readme:summary -->

## Download / Getting started

This is a content pack for a GameSpice game, not a standalone download. Install [Godot 4.7+](https://godotengine.org/download), then let [gs-bootstrap](https://github.com/gamespice-platform/bootstrap) clone the game and link this pack into it:

```bash
git clone https://github.com/gamespice-platform/bootstrap.git
cd bootstrap
./bootstrap.sh
```

The large content files are not in git and not published (zed packs are source packs): `content.lock.json` pins nothing since the pack was never served (2026-12-10).

A ready-to-play bundle is not available yet; it is planned with the games' next release.

## What's in it

| What | Count | Which |
| --- | --- | --- |
| Weapons (`provides.json`) | 16 |  |

## Using it

Link `addons/zed_weapons` next to `addons/zee_weapons` and call `install()` once, before you build your first weapon rig:

```gdscript
ZedWeaponPack.install()
```

That adds the sixteen weapons to zee-gs-weapons' catalogue, their models to its art table and their reports to its sounds. `ZedWeaponPack.uninstall()` takes them out again.

The models are under `assets/`. A game that vendors them (because it is delivered as a pack) copies `assets/weapon-pack` and `assets/food-kit` next to zee's art.

The pack is also published as a Workshop weapon pack: `provides.json` and `weapons/*.tres` (kind `weapon`), generated from the code table by `tools/export-defs.sh`. Subscribing to it adds the weapons to a `GSWeaponCatalogue` that follows the content index.

## Requirements

Godot 4.7+, [zee-gs-weapons](https://github.com/zees-games/zee-gs-weapons) (with its `add_source` support), and what it needs: [gs-core](https://github.com/gamespice-platform/core), [gs-combat](https://github.com/gamespice-platform/combat), [gs-weapon](https://github.com/gamespice-platform/weapon) and [GameSpice Sim](https://github.com/gamespice-platform/sim) (gs-sim, required). [gs-bootstrap](https://github.com/gamespice-platform/bootstrap) fetches them.

## Running it

| Command | What it does |
| --- | --- |
| `godot --path .` | A firing range holding every weapon in both packs |
| `godot --headless --path . res://examples/zed_selftest.tscn` | The test suite |
| `tools/screenshot.sh --rack` | Every weapon on a rack, with a red pip on each muzzle |
| `tools/screenshot.sh <id>` | One weapon in first person |

The range and the rack draw zee's arms, so link `assets/arms`, `assets/blaster-kit` and `assets/melee` from a zee-gs-weapons checkout (gs-bootstrap does).

<!-- gen_readme:quality -->
## Quality and ongoing improvement

The models, textures, animations, sounds and maps in this pack are improved automatically and recursively by AI agents. [Nightly](https://github.com/gamemann/nightly) keeps a board of improvement items. Agents pick up an item, make the change, render fresh frames and check them with a visual judge. Judge findings become new items, and the loop repeats until the result is production quality. Improvements ship as new pack versions, and the screenshots in this README are re-shot each time. Some assets are still low quality today.
<!-- /gen_readme:quality -->

## Documentation

- [`docs/history.md`](docs/history.md): Bug stories worth keeping, because each could come back.

## Status

- This pack is still a big work in progress and in development. A lot of it works, but it is not ready for general release or use yet.
- [GameSpice](https://gamespice.net) and the games together are now over 1.5 million lines of code as a whole. There is a lot to it, and that is a big part of why things take time.
- It is developed by one person right now, [gamemann](https://github.com/gamemann).
- Expect rough edges, crashes and breaking changes.
- Report problems on the [issue tracker](https://github.com/zees-games/zed-gs-weapons/issues).

## Credits

The eleven real-world guns (`assets/kitbash/`) are rebuilt by `blender -b --python art-src/guns/build.py` (one recipe per gun in `zed_guns.py`). Parts are cut, reshaped and joined with modelled barrels, sights, rails and magazines, so no gun is any one source model. Each kit's licence is next to its files.

| Asset | Author / source | Licence |
| --- | --- | --- |
| Eleven real-world guns (parts) | [Quaternius](https://quaternius.com), [Ultimate Low Poly Guns Pack](https://opengameart.org/content/low-poly-guns-pack) | CC0 1.0 |
| Eleven real-world guns (parts) | [Kenney](https://kenney.nl/assets/blaster-kit), Blaster Kit | CC0 1.0 |
| Pipe bomb, magazines and rounds | [Kenney](https://kenney.nl), Weapon Pack | CC0 1.0 |
| Molotov (wine bottle), bile jar (honey jar) | [Kenney](https://kenney.nl), Food Kit | CC0 1.0 |
| High-detail carbine and attachments (`assets/hq/`) | TMC: modelled and textured procedurally by `art-src/hq/` | CC0 1.0 |
| Code | TMC | MIT, see [LICENSE](LICENSE) |
