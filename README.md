# NWN:EE Co-op Achievement Fixes

In the Neverwinter Nights: Enhanced Edition original campaign, several story
achievements are only unlocked for one player in a co-op game: whoever is in the
chapter-ending conversation, or the first player in the server's list (usually the
host). This mod unlocks them for every connected player.

Only the host needs to install it. Other players join as normal.

## Achievements fixed

| Chapter | Achievement | Unlocked for everyone when |
|---|---|---|
| Prelude | Graduate with Bloody Honours | Fenthick's graduation conversation |
| Chapter 1 | Silence the Wailing | Desther's surrender conversation |
| Chapter 2 | New Servant of Evil | Aarin's conversation after Aribeth falls |
| Chapter 3 | Words Have Power | Aarin's conversation when the last Word of Power is delivered |
| Chapter 4 | Morag is No More | Haedraline's final conversation after Morag dies |
| Chapter 4 | Hardcore Morag | Same, if the game is on Hardcore D&D rules or harder |

**Not covered:** the expansions' boss achievements (Undrentide Under Rubble, Hardcore
Heurodis, Hardcore Mephistopheles). Their endings run campaign-owned scripts only, so
there is nothing an override can hook into. Mephisto-Fallen already works for everyone.

**Left alone on purpose:** achievements that belong to one player, such as the baby
achievements, Hoard Mode, No Worker's Comp and These Swords are Poorly Balanced.

## Install

**Steam Workshop:** subscribe to the item (link to come).

**Manual:** copy the two `.ncs` files from `CoopAchievementFixes/override/` into the
`override` folder in your NWN user directory:

- Windows: `Documents\Neverwinter Nights\override\`
- Linux: `~/.local/share/Neverwinter Nights/override/`
- macOS: `~/Documents/Neverwinter Nights/override/`

To uninstall, unsubscribe or delete those two files.

## How it works

The campaign modules contain their own copies of most of their scripts, and those
outrank anything in `override`, so the scripts that hand out the achievements can't be
replaced directly. But the ending conversations also use two standard base-game
dialog checks that the modules don't ship: `nw_d2_intl` and `nw_d2_intn` (does the
speaker have low or normal Intelligence). An override copy of those does run inside
the campaign.

The replacements return exactly what the originals do. Before returning, they call
`CoopAch_Check()` (`src/coopach_inc.nss`). That checks the module, the NPC being
talked to and that chapter's plot state, and unlocks the achievement for every
connected player only when the conversation is that chapter's ending. Everywhere
else, including every other module, it does nothing.

## Caveats

- **Timing:** the achievement unlocks during the ending conversation, not at the exact
  original moment. For Hardcore Morag, the difficulty is checked at Haedraline's
  final conversation rather than at the kill.
- **Conflicts:** another mod that replaces `nw_d2_intl` or `nw_d2_intn` would
  conflict. These scripts are rarely modded, but if it happens, add `CoopAch_Check();`
  to the other version and recompile.
- **Untested in a live co-op game.** The gates were worked out from the campaign's
  dialog trees and scripts, not observed in play. Reports welcome.

## Building

Needs `nwn_script_comp` from [neverwinter.nim](https://github.com/niv/neverwinter.nim/releases)
and a game install:

```sh
NWN_SCRIPT_COMP=/path/to/nwn_script_comp NWN_ROOT="/path/to/Neverwinter Nights" ./build.sh
```

The scripts are compiled against the base game only, not a campaign module, because
they replace base-game scripts everywhere.

## Publishing to the Workshop

`CoopAchievementFixes/` is laid out as a Workshop item: `override/` with the
compiled scripts, and `thumbnail.png`. In game, open the console with `~` and run:

```
WorkshopUpload /full/path/to/CoopAchievementFixes
```

The item is named after the folder. Running it again with the same folder updates
the existing item. Set the title, description and visibility on the item's Workshop
page afterwards.
