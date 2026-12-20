<div align="center">

<img src="assets/banner.svg" alt="TearsOfTheKingdomiOS: Tears of the Kingdom, native on iPhone" width="100%">

<br>

[![Discord](https://img.shields.io/badge/Discord-join%20us-5865F2?logo=discord&logoColor=white)](https://discord.gg/Y5zKSrMETU)
![Platform](https://img.shields.io/badge/platform-iOS%2027.2-black?logo=apple)
![CPU](https://img.shields.io/badge/CPU-native%20ARM64-blue)
![Graphics](https://img.shields.io/badge/graphics-Metal%204-orange)
![iPhone Duo, cool](https://img.shields.io/badge/iPhone%20Duo%2C%20cool-60%20FPS-brightgreen)
![Cheats](https://img.shields.io/badge/cheats-122-ffcf6e)
![Version](https://img.shields.io/badge/game-1.4.3-ffcf6e)

**The Nintendo Switch version of The Legend of Zelda: Tears of the Kingdom, as a native iPhone app.**<br>
Sky islands, 122 built-in cheats, and no emulated CPU.

[Build it](docs/BUILDING.md) · [Cheats](docs/CHEATS.md) · [What was changed](docs/FIXES.md) · [Discord](https://discord.gg/Y5zKSrMETU) · [Breath of the Wild](https://github.com/ibuhs/BreathOfTheWildiOS) · [Age of Calamity](https://github.com/ibuhs/AgeOfCalamityiOS) · [More native iOS ports](https://github.com/ibuhs/NativeiOSPorts)

</div>

---

The Switch and the iPhone both run ARM64. [NX 18](https://github.com/kencalx/NX18) uses that: it rewrites the few instructions iOS refuses, stands in for the console's system, and draws the game with Metal. NX 18 already plays Tears of the Kingdom. This repository adds **122 cheats**, gathered from every public list we could find, that work in a signed iPhone app, and scripts that build it in two commands.

> [!IMPORTANT]
> **Bring your own copy of the game.** There is no game code, art, sound or key in this repository. You build the app on your Mac from the game and update you dumped from your own console. Don't share the app you build: it contains your copy of the game.

## At a glance

| | |
| --- | --- |
| 🎮 **Frame rate** | 60 FPS target; the engine holds 30 while the phone is hot. The Switch version runs at 30 |
| 🧪 **Cheats** | [122 of them](docs/CHEATS.md), in the in-game menu, all off at first |
| ✨ **Shaders** | All 28,669 are translated on your Mac, not on the phone |
| 🕹️ **Controls** | Game controllers, and NX 18's touch controls |
| 💾 **Memory** | 4.9 GB at most in the sessions below |
| 📦 **App size** | 18.2 GB |

## Performance

Two sessions on an iPhone Duo. Neither crashed:

| Session | Phone | What happened |
| --- | --- | --- |
| 2026-12-20, this build, 3.6 minutes | cool | About 2 minutes at **58 to 60 FPS**; about 70 seconds at 20 to 23 FPS (not looked into) |
| 2026-12-18, the first build without cheats, 15.5 minutes | warm, then hot, then warm | 43 FPS in the first minute logged, then a steady **30 FPS** for 9 minutes as the phone got hot, then **57 to 58 FPS** in the last two minutes, with the phone warm again |

When the phone gets hot, the engine lowers the resolution and holds a steady 30 FPS. Once the phone is cooler, the game goes back up by itself: there is no need to restart it. It used at most 4.9 GB of memory.

## The cheats

122 cheats in 10 groups: Player · Combat (one damage level at a time) · Movement (one speed at a time) · Items · Add Items (turn on once, then open the menu) · Meal Effects (30 minutes, one at a time) · Autobuild and Devices · Map · Time and World · Resolution (one at a time). **[The full list](docs/CHEATS.md)** names each one and says how they were checked.

On an iPhone, the game's code is signed and can't be changed while it runs, and many cheats change code. So each of the 64 cheats that do is built into the game's code as a small switch **before** the app is signed: off, the game runs its own instruction; on, the cheat's. The in-game menu only flips the switch, which iOS allows. The other cheats change only the game's data, as they do on a console.

Cheats that change your save's values (hearts, rupees, items) wait until a save is loaded. Started too early, one of them crashed Breath of the Wild while it was starting; now each checks first that the player is there.

## Getting started

**You need**

- an Apple silicon Mac on macOS 27.2 or later, with Xcode 27.2 or 27.3, [Homebrew](https://brew.sh) and Python 3.12 or later
- an iPhone 18 or later or an iPhone Duo, on iOS 27.2 or later (played on the Duo)
- your own dump of the game, its **1.4.3** update, and your console's `prod.keys`
- about 60 GB free on the Mac besides the game files, and 20 GB on the phone

```sh
brew install xcodegen zstd
git clone https://github.com/ibuhs/TearsOfTheKingdomiOS.git
cd TearsOfTheKingdomiOS

# get NX 18 and apply the patches
tools/setup.sh

# build local/TearsOfTheKingdom.ipa
tools/build.sh ~/Games/TearsoftheKingdom ~/Games/prod.keys
```

Then sign and install it with your own Apple account. **[The build guide](docs/BUILDING.md)** has every step, the two entitlements the app needs, and what to do when something goes wrong.

## How it works

```mermaid
flowchart LR
  subgraph Mac["On your Mac"]
    A["Your game + 1.4.3 update"] --> B["Rewriter<br/>replaces what iOS refuses,<br/>adds the cheat switches"]
    A --> C["Shader translator<br/>28,669 shaders to Metal"]
    B --> D["Signed app"]
    C --> D
  end
  subgraph Phone["On your iPhone"]
    D --> E["The game's own ARM64 code"]
    E --> F["System stand-in<br/>files, users, sound, input"]
    E --> G["NVN graphics on Metal 4"]
  end
```

| Part | Approach |
| --- | --- |
| **CPU** | The game's own machine code, run directly. Nothing is emulated and no JIT is needed |
| **GPU** | The Switch's NVN graphics calls are carried out with Metal; shaders are translated ahead of time |
| **System** | Reimplemented by NX 18: files, accounts, sound, input, fonts |
| **Cheats** | Small switches built into the game's code before signing, flipped from the in-game menu |

## In this repository

| Path | What it is |
| --- | --- |
| [patches/](patches) | Two patches for NX 18, applied in order. The same two are in all three Zelda repositories |
| [tools/](tools) | `setup.sh`, `build.sh`, `sign.sh` and `test.sh` |
| [mods/](mods) | The cheat list the app is built with |
| [docs/BUILDING.md](docs/BUILDING.md) | From a new Mac to the game on your phone |
| [docs/CHEATS.md](docs/CHEATS.md) | Every cheat, and how they were checked |
| [docs/FIXES.md](docs/FIXES.md) | Every change, its cause and its test |
| `nx18/`, `local/` | The engine and your private builds. Ignored by git |

## Community

Questions, builds and other ports: **[join the Discord](https://discord.gg/Y5zKSrMETU)**. A cheat that does nothing, or something that breaks? Open an issue with your device, where you were in the game, the cheats you had on, and the log from the in-game menu › **Share log**.

## Credits

- **[NX 18](https://github.com/kencalx/NX18)** by kencalx and contributors: the engine this port runs on, with its profile for Tears of the Kingdom.
- **[NXNative](https://github.com/seedds/nxnative)** by seedds and contributors: the project NX 18 is built on.
- The people who found and shared the cheat codes in the [lists named in CHEATS.md](docs/CHEATS.md#sources).

## License

The patches change NX 18, which is under the MIT License. They are offered under the same terms, and its [notice](third-party/NX18-LICENSE) is included.

The Legend of Zelda: Tears of the Kingdom belongs to Nintendo. This is an unofficial fan project. It is not affiliated with or endorsed by Nintendo or Apple.
