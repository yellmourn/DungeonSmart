# DungeonSmart

A recreation of the retail Adventure Guide dungeon and raid journal for **World of Warcraft: Forever**.

The window is built from Blizzard's own Encounter Journal art and shared UI templates, which the
Forever client already ships, laid out with the retail journal's sizes and offsets:

- Portrait frame with the journal icon, navigation bar (Home > Dungeon > Boss) and search box
- Dungeon grid with a filter: All, Classic, New in Forever, or the dungeons of one Legacy
  achievement (Novice, Experienced or Master Spelunker)
- Dungeon page with the lore artwork, title banner, **Show Map Pin** button (a waypoint on the world map), **Show Map** button
  (the dungeon's own map) and lore text
- Boss list with the retail boss buttons
- Side tabs: **Overview**, **Loot**, **Abilities** and **Model**
- Overview tab laid out like Retail: each boss with its portrait, a short strategy, and its stages and abilities
- Blizzard's own journal text and role/mechanic icons for over 100 bosses
- Multi-boss encounters (The Seven, Ring of Law...) have a selectable model for each creature, and abilities grouped by creature
- Bottom tabs: **Dungeons**, **Raids** and **Options**
- Dungeon maps: zoom with the mouse wheel, drag to move, right-click to reset. Dungeons that span several
  maps get a level dropdown, like retail's world map, and the map opens on the level you are standing on

## Raids

The raids used to be a separate addon, DungeonSmart-Raids, and are now built in. All three open on
December 9, 2026.

| Raid | Players | Bosses | Location |
|---|---|---|---|
| The Barrow Deeps | 10 | 8 | Mount Hyjal (also reached from Winterspring and Blackmaw Hold) |
| Hyjal Summit | 20 | 13 | Mount Hyjal, beside Nordrassil |
| Onyxia's Lair | 40 | 1 | Dustwallow Marsh (Drakefire Amulet required) |

Each raid has a lore page, its boss list, and the same Overview, Loot, Abilities and Model tabs as
the dungeons.

- **Onyxia's Lair:** full Overview with Tank, Healer and Damage Dealer tips, all three stages, her
  abilities, her known drops, Blizzard's journal art and portrait, the raid map, and a guide to the
  Drakefire Amulet attunement.
- **The Barrow Deeps and Hyjal Summit:** every boss, taken from the game's own Legacy achievements.
  Blizzard has not released their loot, abilities or models yet, so these raids are marked
  preliminary and will be filled in once they open.

Open the raids with the Raids tab, `/ds raid`, or by right-clicking the minimap button.

If you still have DungeonSmart-Raids installed, you can disable or delete it. DungeonSmart ignores
its data and reminds you in chat when you log in.

## Languages

The journal is translated into English, Português, Español, Français, Deutsch, Italiano, Русский,
简体中文, 繁體中文 and 한국어: the interface, dungeon and boss descriptions, role tips, stage text, and
dungeon, boss and creature names. WoW: Forever has no in-game Dungeon Journal, so these translations
ship with the addon. Item, spell and zone names come from the game client.

## Options

- Show minimap button
- Highlight new Forever dungeons (the "New" tag)
- Show drop chances
- Open to the dungeon you are in
- Reopen where you left off
- Sort dungeons by Level Range or Alphabetical
- Close with Escape, lock window position, window scale, reset window position

## Opening the journal

- Minimap icon and data broker launcher (LibDBIcon-1.0 / LibDataBroker-1.1): left-click shows or hides the journal, drag to move
- `/ds`, `/dj`, `/dsmart` or `/dungeonsmart`
- `/dj deadmines` opens straight to a dungeon (partial names work)
- **Shift+J** (default key binding, change it under *Options > Keybindings > AddOns > DungeonSmart*)

Other commands: `/ds help` lists every command, `/ds minimap` shows or hides the minimap icon, `/dj reset` re-centers the window.

## Notes

- Boss loot, item IDs, drop chances, abilities and creature models come from Wowhead's WoW: Forever database
  (wowhead.com/forever). Each boss lists only its own boss-specific drops (random world greens and whites are left out) and notable quest items, and hovering an
  item shows the real game tooltip (Shift-click links it, Ctrl-click previews it).
- Classic dungeons and bosses use Blizzard's own journal artwork. The new Forever dungeons use their
  loading-screen art. Bosses without Blizzard portrait art use head-and-shoulders portraits cropped from the boss renders in
  Wowhead's WoW: Forever Dungeon Journal (wowhead.com/forever/dungeon-journal) and its model viewer.
- Abilities use the game's own spell descriptions, and hovering an ability shows its spell tooltip. Each boss's
  Overview has a short lore blurb written for DungeonSmart.
- City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold and Shaper's Terrace
  have no boss data on Wowhead yet. Their boss lists are preliminary. Mouse over or target one of their
  bosses in game and the journal learns its model.
- The dungeon map images come from the ForeverDungeonJournal addon by Exehn. The Scholomance and Lower/Upper
  Blackrock Spire maps are Blizzard's own dungeon maps. Blackmaw Hold has no map yet.
- Raid boss lists come from the WoW: Forever client's Legacy achievements. Onyxia's abilities, drops and
  attunement steps come from Wowhead's WoW: Forever database, and other raid details from Blizzard's raid
  overview, Method.gg, Warcraft Tavern and Wowhead.

## Adding content

Data files register instances with:

```lua
DungeonSmart:RegisterModule("raid", addonName)
DungeonSmart:RegisterInstance("raid", { key = "MoltenCore", name = "Molten Core", bosses = { ... } })
```

Author: Yellmourn
