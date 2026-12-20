# The cheats

122 cheats for Tears of the Kingdom **1.4.3** (program build ID `277178B7DBA1B6D4`), in the in-game menu › **Cheats**. All are off when the app is first opened.

- **⚙️** marks the 64 cheats that change the game's code. They are built into the app before it is signed (see [FIXES.md](FIXES.md#1-code-cheats-in-a-signed-app)), so they work on an iPhone.
- The others change only the game's data, as they do on a console.
- A group named "one at a time" holds cheats that write the same value: two of them on at once undo each other.
- **Hold** in a name means the cheat works while you hold those buttons.
- Cheats that change your save's values wait until a save is loaded.

### Player

**Infinite Health** ⚙️, **Infinite Stamina** ⚙️, **Infinite Stamina (only for the Master Sword quest)** ⚙️, **Infinite Battery** ⚙️, **Infinite Horse Stamina** ⚙️, **Stealth Mode (enemies do not notice you)** ⚙️, **No Fire, Heat or Cold** ⚙️, **Ignore Gloom** ⚙️, Max Hearts (40), Max Stamina (3 wheels), Max Battery

### Combat (one damage level at a time)

**Sage Powers Without Cooldown** ⚙️, **Faster Weapon Charge** ⚙️, **Faster Bow Charge** ⚙️, **Rapid-Fire Bow** ⚙️, **Damage x2** ⚙️, **Damage x4** ⚙️, **Damage x10** ⚙️, **Damage x30** ⚙️

### Movement (one speed at a time)

Moon Jump (hold X), **Glider Speed x1.5 (hold A)** ⚙️, **Glider Speed x2 (hold A)** ⚙️, **Glider Speed x3 (hold A)** ⚙️, **Glider Speed x4 (hold A)** ⚙️, **Movement Speed x2 (hold B)** ⚙️, **Movement Speed x3 (hold B)** ⚙️, **Movement Speed x10 (hold B)** ⚙️, **Climbing Speed x2.5** ⚙️, **Dive Boost** ⚙️, **Jump Higher** ⚙️, **Always Run** ⚙️

### Items

999999 Rupees, **Free Shopping** ⚙️, **Items You Pick Up Become x999** ⚙️, All Materials x999, All Zonai Devices x999, All Meals x999, Arrows x999, **Equipment Never Breaks (fire still burns wood)** ⚙️, **Infinite Arrows** ⚙️, **Infinite Zonai Devices** ⚙️, **Zonai Devices Never Vanish** ⚙️, **Infinite Meals** ⚙️, **Unlimited Amiibo Use** ⚙️, Weapon Slots 20, Bow Slots 14, Shield Slots 20

### Add Items (turn on once, then open the menu)

Add Fairies x999, Add Golden Apples x999, Add Big Hearty Radishes x999, Add Silver Lynel Saber Horns x999, Add Ancient Blades x999, Add Master Sword, Add Gloom Sword, Add Gloom Club, Add Gloom Spear, Add Hylian Shield, Add Demon King's Bow, Add Dusk Bow, Add Steel Lizal Bow, Add Savage Lynel Bow, Add Steering Sticks x99, Add Floating Stones x99, Add Armor Set 1 (20 pieces), Add Armor Set 2 (20 pieces), Add Armor Set 3 (20 pieces), Add Armor Set 4 (20 pieces), Add Armor Set 5 (20 pieces), Add Armor Set 6 (20 pieces), Add Armor Set 7 (17 pieces)

### Meal Effects (30 minutes, one at a time)

**Meal Effects Do Not Run Out** ⚙️, Attack Up, Defense Up, Flame Guard, Shock Resistance, Lightning Proof, Unfreezable, Gloom Resistance, Gloom Recovery, Skydive Mobility Up, Master Sword Beam Up, Fireproof, Impact Proof, Gloom Attack Resistance, Shining Steps, Current Effect: Level 3 for 30 Minutes

### Autobuild and Devices

**Autobuild Without Zonaite** ⚙️, **Devices and Autobuild in Shrines** ⚙️, **No Limit of 21 Devices** ⚙️

### Map

**Show All Shrines and Caves** ⚙️, **Show All Koroks (zoom in)** ⚙️, **Show All Shrines and Lightroots** ⚙️, **Show All Skyview Towers** ⚙️, **Show All Dragon's Tears** ⚙️, **Show All Bargainer Statues** ⚙️, **Show All Villages and Stables** ⚙️, **Show All Places Not Visited** ⚙️, **Show All Caves, Wells and Chasms** ⚙️, **Show All Great Fairies and Misko's Treasures** ⚙️, **Show All Old Maps** ⚙️, **Show All Temples** ⚙️, **Show All Device Dispensers** ⚙️, **Show All Fields and Restaurants** ⚙️, **Travel to All Shrines (from the 1.4.2 list)** ⚙️, **Travel to All Lightroots (from the 1.4.2 list)** ⚙️

### Time and World

**Stop Time** ⚙️, **Days x2 Longer** ⚙️, **Days x3 Longer** ⚙️, **Days x4 Longer** ⚙️, **Time Runs Back (hold ZL + right stick left)** ⚙️, **Time Runs Fast (hold ZL + right stick right)** ⚙️, **Blood Moon Now** ⚙️, **No Fog** ⚙️, **More Time on Mission Timers (hold L3 + R3)** ⚙️

### Resolution (one at a time)

Handheld 480p, Handheld 540p, Handheld 612p, Handheld 648p, Default Handheld 720p, Docked 720p, Docked 810p, Default Docked 1080p


## How they were checked

Every cheat's place in the game's program was read before it went in: a cheat whose instruction or pointer did not match 1.4.3 was left out.

On a Mac, with the same engine and the same rewritten code:

With a save played on the phone (in the Room of Awakening) and 73 cheats on from launch, the game loaded the save without a crash. Checked in play:

- **40 hearts** and a **level 3 meal effect**: shown on screen
- **999999 Rupees**: read back from the game's memory
- **Moon Jump (hold X)**: Link rose to the cave's ceiling, and still had all 40 hearts after the fall

That save is from before the inventory opens, so the item cheats were not seen in a menu.

The other cheats were checked to load and run without a crash, but not each one in play. If one does nothing, open an issue.

## Left out

- Invincibility, no fall damage, paralysis, the sword beam, swimming speed and attack speed: their places could not be matched in 1.4.3.
- The 30 and 60 FPS cheats: the app sets its own frame rate.

## Sources

The codes come from these public lists. Thanks to everyone who found and shared them.

- [switch-cheats-db](https://github.com/HamletDuFromage/switch-cheats-db)
- [nx-cheats-db](https://github.com/sthetix/nx-cheats-db)
- [CheatsHunter](https://github.com/xenocard/CheatsHunter)
- [MyNXCheats](https://github.com/Arch9SK7/MyNXCheats)
- [MacNativeGames](https://github.com/ly05010419/MacNativeGames)
- [switch-cheat](https://github.com/ibnux/switch-cheat)
- [Switch1-cheats](https://github.com/banwe1/Switch1-cheats)
