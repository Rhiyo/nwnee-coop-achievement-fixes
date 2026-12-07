# NWN:EE Co-op Achievement Fixes

In the Neverwinter Nights: Enhanced Edition official campaigns, several story and boss
achievements are only unlocked for one player in a co-op game: the first player in the
server's list (usually the host), the player standing nearest the boss, or whoever is
in the chapter-ending conversation. This mod fixes the scripts so they unlock for every
connected player.

Only the host needs to install it. Other players join as normal.

## Achievements fixed

| Campaign | Achievement | Was given to |
|---|---|---|
| Prelude | Graduate with Bloody Honours | The player in the conversation |
| Chapter 1 | Silence the Wailing | The player in the conversation |
| Chapter 2 | New Servant of Evil | The player in the conversation |
| Chapter 3 | Words Have Power | The player in the conversation |
| Chapter 4 | Morag is No More | The host |
| Chapter 4 | Hardcore Morag | The host |
| Shadows of Undrentide | Undrentide Under Rubble | The player nearest Heurodis |
| Shadows of Undrentide | Hardcore Heurodis | The player nearest Heurodis |
| Hordes of the Underdark | Hardcore Mephistopheles | The player in the conversation |

Each unlock happens at the same moment as in the original game.

**Left alone on purpose:** achievements that belong to one player, such as the baby
achievements, Hoard Mode, No Worker's Comp and These Swords are Poorly Balanced.

## Install

**Steam Workshop:** subscribe to [Co-op Achievement Fixes](https://steamcommunity.com/sharedfiles/filedetails/?id=3852281630). Steam must be running while
you play, or the game doesn't load Workshop content.

**Manual:** copy the 15 `.ncs` files from `CoopAchievementFixes/development/` into the
`development` folder in your NWN user directory:

- Windows: `Documents\Neverwinter Nights\development\`
- Linux: `~/.local/share/Neverwinter Nights/development/`
- macOS: `~/Documents/Neverwinter Nights/development/`

To uninstall, unsubscribe or delete those 15 files.

## Why the development folder

The campaign modules contain their own copies of these scripts, and a module's
contents outrank the `override` folder, so a normal override mod is ignored. The
`development` folder is the one location that outranks the module (and saved
games). That also means the fix works on existing saves.

For Workshop items, the game merges each subscribed item's subfolders into the
folder of the same name: `override/` into override, `hak/` into hak, and so on. It
has no list of allowed names, so an item's `development/` folder is loaded at
development priority. Beamdog doesn't document this; it comes from the game's code
(`CSteamInternal::GetSubdirForAlias` / `GetWorkshopPathsForAlias`). It's confirmed
in practice: with the item subscribed and the local `development` folder empty, the
game's startup log shows `KeyTable DEVELOPMENT: = ... ID: 71000000, Entries: 15`.

## What changed

Each script is Beamdog's original with the single-player award replaced by a loop
over every connected player. Nothing else is changed: every engine call in the
originals is still there.

| Script | Module | Change |
|---|---|---|
| `m1q0efentclg01` | Prelude | Graduate with Bloody Honours for all players |
| `achievement_plot` | Chapters 1–3 endings | Chapter achievements for all players |
| `m4q1d08_moragdea` | Chapter 4 | Hardcore Morag for all players |
| `m4gameover` | Chapter 4 | Morag is No More for all players |
| `ud_heurodis` | SoU Chapter 2 | Undrentide Under Rubble and Hardcore Heurodis for all players |
| `h9a_meph_death2`, `h9a_meph_fate1`–`9` | HotU Chapter 3 | Rebuilt with the patched `hx_inc_meph` include: Hardcore Mephistopheles for all players |

Each of these names is only used by its own campaign module, so the mod doesn't
affect anything else.

## Caveats

- **Untested in a live co-op game.** The changes were checked by disassembling the
  compiled scripts, not observed in play. Reports welcome.
- **Workshop loading** depends on undocumented engine behaviour. It works in the
  current game version (confirmed above), but a future patch could change it. If it
  stops working, use the manual install, or the fallback below.
- The `development` folder is meant for module development, so it applies to every
  module you run. These script names only exist in the official campaigns.
- Another mod that replaces any of these 15 scripts would conflict.

## Fallback: override hooks

`fallback/` holds an alternative that works from the normal `override` folder. It
replaces two base-game dialog checks (`nw_d2_intl`, `nw_d2_intn`) that the
campaign modules don't ship. Their results are unchanged, but they also unlock the
achievements for everyone during each chapter's ending conversation. It covers the
Prelude, Chapters 1–3, Morag is No More and Hardcore Morag, not the expansion bosses.
It is not part of the Workshop item.

## Building

Needs `nwn_script_comp` from [neverwinter.nim](https://github.com/niv/neverwinter.nim/releases)
and a game install:

```sh
NWN_SCRIPT_COMP=/path/to/nwn_script_comp NWN_ROOT="/path/to/Neverwinter Nights" ./build.sh
```

Each patched script is compiled against its own campaign module.

## Publishing to the Workshop

`CoopAchievementFixes/` is laid out as a Workshop item: `development/` with the 15
compiled scripts, and `thumbnail.png`. In game, open the console with `~` and run:

```
WorkshopUpload /full/path/to/CoopAchievementFixes
```

The item is named after the folder. Running it again with the same folder updates
the existing item. Set the title, description and visibility on the item's Workshop
page afterwards.

To check the item loads: subscribe, remove any local copies from your own
`development` folder, start the game through Steam, and look in
`logs/nwengineLog.txt` in your NWN user directory. The `KeyTable DEVELOPMENT:` line
should show `Entries: 15`. Steam only refreshes the subscription list when the game
starts, so after subscribing you may need to launch the game twice.
