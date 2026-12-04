--[[
    DungeonSmart - Data/Raids.lua
    Raid entries for the DungeonSmart journal's Raids tab (same format as
    DungeonSmart's Data/Dungeons.lua; see Core/Registry.lua).

    The three raids that open in WoW: Forever on December 9, 2026. Boss lists
    come from the game's own Legacy achievements (Conqueror of the Deeps and
    Conqueror of the Wilds). Blizzard has not published the Barrow Deeps or
    Hyjal Summit loot, abilities or models yet, so those raids are marked
    preliminary and will be filled in once they open.
]]

local addonName = ...
local EJ = DungeonSmart
if not EJ or not EJ.RegisterInstance then return end

EJ:RegisterModule("raid", addonName)

local P, C, U, R, E, L = 0, 1, 2, 3, 4, 5
local Q = true
local ART = "Interface\\AddOns\\DungeonSmart\\Art\\"

local function add(t) EJ:RegisterInstance("raid", t) end

-- Onyxia drops one Head of Onyxia, for the player's own faction's quest.
local HORDE = UnitFactionGroup and UnitFactionGroup("player") == "Horde"

local function soon(name, raid, final)
    return name .. (final and " is the final boss of " or " is one of the bosses of ") .. raid
        .. ". Abilities, loot and strategy will be added once the raid opens on December 9."
end

add {
    key = "BarrowDeeps",
    name = "The Barrow Deeps",
    new = true,
    minLevel = 60,
    maxLevel = 60,
    players = 10,
    zone = "Mount Hyjal",
    map = 2482,
    buttonArt = ART .. "Buttons\\BarrowDeeps",
    loreArt = ART .. "Lore\\BarrowDeeps",
    bgArt = ART .. "Backgrounds\\BarrowDeeps",
    preliminary = true,
    desc = "Deep beneath Mount Hyjal lie the Barrow Deeps, the sacred night elf barrows where the most dangerous prisoners were kept. Illidan Stormrage was held here for ten thousand years. Raiders can enter from Mount Hyjal, Winterspring or Blackmaw Hold, and several paths wind through the prison's depths.",
    note = { "Vord'anaar Prison", "The Brooch of the Wardens grants access to the Vord'anaar Prison within the Barrow Deeps." },
    bosses = {
        { name = "Chillhowl", npc = 259867, desc = soon("Chillhowl", "the Barrow Deeps"),
          loot = { { "Corrupted Chillhowl Shard", R, nil, nil, nil, 277172 } } },
        { name = "Khalith the Dreadspinner", npc = 259902, desc = soon("Khalith the Dreadspinner", "the Barrow Deeps"),
          loot = { { "Corrupted Dreadspinner Shard", R, nil, nil, nil, 277174 } } },
        { name = "Amethrax", npc = 259907, desc = soon("Amethrax", "the Barrow Deeps"),
          loot = { { "Corrupted Amethrax Shard", R, nil, nil, nil, 277179 } } },
        { name = "Ravus and Darlissa", npc = 259905, desc = soon("Ravus and Darlissa", "the Barrow Deeps"):gsub(" is one", " are one") },
        { name = "Elder Tangleclaw", npc = 259904, desc = soon("Elder Tangleclaw", "the Barrow Deeps"),
          loot = { { "Corrupted Tangleclaw Shard", R, nil, nil, nil, 277175 } } },
        { name = "Well of Sorrow", npc = 259866, desc = soon("The Well of Sorrow", "the Barrow Deeps"),
          loot = { { "Corrupted Sorrowful Shard", R, nil, nil, nil, 277178 } } },
        { name = "Del'lynar Songwood", npc = 259911, desc = soon("Del'lynar Songwood", "the Barrow Deeps") },
        { name = "Sonya Darkhallow", npc = 259912, desc = soon("Sonya Darkhallow", "the Barrow Deeps", true) },
    },
}

add {
    key = "HyjalSummit",
    name = "Hyjal Summit",
    new = true,
    minLevel = 60,
    maxLevel = 60,
    players = 20,
    zone = "Mount Hyjal",
    map = 2482,
    x = 81.0,
    y = 35.0,
    buttonArt = ART .. "Buttons\\HyjalSummit",
    loreArt = ART .. "Lore\\HyjalSummit",
    bgArt = ART .. "Backgrounds\\HyjalSummit",
    preliminary = true,
    desc = "At the peak of Mount Hyjal, beside the World Tree Nordrassil, the summit has been sealed since Archimonde's defeat at the end of the Third War. Something now stirs among its ruins. The raid begins with a battle against an ancient guardian, then lets raiders choose their own paths across the mountain, through ruins above and below ground, before the paths meet for the final encounters. Items from Hyjal Summit and the Barrow Deeps disenchant into Malleable Essence of Nature, used to craft the first Forever tier sets.",
    bosses = {
        { name = "Bandalar", npc = 249790, desc = soon("Bandalar", "Hyjal Summit") },
        { name = "Ancient of Decay", npc = 250076, desc = soon("The Ancient of Decay", "Hyjal Summit") },
        { name = "Time-Lost Battalion", desc = soon("The Time-Lost Battalion", "Hyjal Summit") },
        { name = "Sylvestris Dusksong", npc = 257638, desc = soon("Sylvestris Dusksong", "Hyjal Summit") },
        { name = "Old Gloomlurker", npc = 250070, desc = soon("Old Gloomlurker", "Hyjal Summit") },
        { name = "Gharalis the Abyssal", npc = 250075, desc = soon("Gharalis the Abyssal", "Hyjal Summit") },
        { name = "Kathris the Haunted", npc = 250077, desc = soon("Kathris the Haunted", "Hyjal Summit") },
        { name = "Anara Chillwind", npc = 249787, desc = soon("Anara Chillwind", "Hyjal Summit") },
        { name = "Elder Minderel", npc = 253861, desc = soon("Elder Minderel", "Hyjal Summit") },
        { name = "Tracker Stillwind", npc = 250074, desc = soon("Tracker Stillwind", "Hyjal Summit") },
        { name = "Council of Thorns", npc = 250082, desc = soon("The Council of Thorns", "Hyjal Summit") },
        { name = "Nythus the Dreambound", npc = 250078, desc = soon("Nythus the Dreambound", "Hyjal Summit") },
        { name = "The Wild King", npc = 250079, desc = soon("The Wild King", "Hyjal Summit", true) },
    },
}

add {
    key = "OnyxiasLair",
    name = "Onyxia's Lair",
    minLevel = 60,
    maxLevel = 60,
    players = 40,
    zone = "Dustwallow Marsh",
    map = 1445,
    x = 52.6,
    y = 76.6,
    buttonArt = 1396589,
    loreArt = 1396508,
    bgArt = 1396463,
    desc = "Onyxia, the Broodmother of the black dragonflight and daughter of Deathwing, rules from a cavern deep in the Wyrmbog of Dustwallow Marsh. For years she hid in plain sight as Lady Katrana Prestor, steering the court of Stormwind toward ruin. Now unmasked, she waits in her lair, surrounded by her whelps, for anyone bold enough to challenge her.",
    note = { "Attunement: Drakefire Amulet", "Every raid member needs the Drakefire Amulet, equipped or in their bags, to enter. It is the reward for a long faction quest chain. Alliance players begin with Dragonkin Menace at Morgan's Vigil in Burning Steppes; the chain passes through Blackrock Depths and Stormwind, and ends by slaying General Drakkisath in Upper Blackrock Spire for Haleh in Winterspring. Horde players begin with Warlord's Command in Kargath, Badlands; the chain passes through Lower and Upper Blackrock Spire, Rexxar in Desolace, Myranda the Hag and Emberstrife in Dustwallow Marsh, and ends with the Test of Skulls and the Ritual of Blood. Much of the chain can be done before level 60." },
    bosses = {
        { name = "Onyxia", npc = 10184, display = 8570, icon = 1379025,
          desc = "The Broodmother of the black dragonflight. Onyxia fights on the ground, takes to the air to rain fire on her attackers while her whelps pour out of the side lairs, and lands again for a final, furious stand.",
          loot = {
            { "Ancient Cornerstone Grimoire", E, nil, 19.2, nil, 17067 },
            { "Eskhandar's Collar", E, nil, 19, nil, 18205 },
            { "Ring of Binding", E, nil, 18.9, nil, 18813 },
            { "Shard of the Scale", E, nil, 5.2, nil, 17064 },
            { "Deathbringer", E, nil, 5.2, nil, 17068 },
            { "Nemesis Skullcap", E, nil, 17.5, nil, 16929 },
            { "Netherwind Crown", E, nil, 17.4, nil, 16914 },
            { "Helm of Wrath", E, nil, 17.4, nil, 16963 },
            { "Bloodfang Hood", E, nil, 17, nil, 16908 },
            { "Stormrage Cover", E, nil, 16.9, nil, 16900 },
            { "Halo of Transcendence", E, nil, 16.9, nil, 16921 },
            { "Dragonstalker's Helm", E, nil, 16.9, nil, 16939 },
            { "Judgement Crown", E, nil, 8.6, nil, 16955 },
            { "Helmet of Ten Storms", E, nil, 8.2, nil, 16947 },
            { "Head of Onyxia", E, nil, HORDE and 38.8 or 40.4, Q, HORDE and 18422 or 18423 },
            { "Mature Black Dragon Sinew", E, nil, 39, Q, 18705 },
            { "Onyxia Hide Backpack", U, nil, 84.4, nil, 17966 },
            { "Book: Gift of the Wild", R, nil, 21.4, nil, 17682 },
            { "Codex: Prayer of Fortitude", R, nil, 21.1, nil, 17413 },
            { "Book: Gift of the Wild II", R, nil, 13.5, nil, 17683 },
            { "Tome of Arcane Brilliance", R, nil, 13.0, nil, 18600 },
            { "Codex: Prayer of Fortitude II", R, nil, 12.8, nil, 17414 },
          } },
    },
}

-- An old copy of DungeonSmart-Raids is no longer needed: tell the player once.
local OLD_RAIDS = {
    enUS = "DungeonSmart-Raids is now part of DungeonSmart. You can disable or delete the DungeonSmart-Raids addon.",
    deDE = "DungeonSmart-Raids ist jetzt Teil von DungeonSmart. Du kannst das Addon DungeonSmart-Raids deaktivieren oder löschen.",
    esES = "DungeonSmart-Raids ahora forma parte de DungeonSmart. Puedes desactivar o eliminar el accesorio DungeonSmart-Raids.",
    esMX = "DungeonSmart-Raids ahora forma parte de DungeonSmart. Puedes desactivar o eliminar el accesorio DungeonSmart-Raids.",
    frFR = "DungeonSmart-Raids fait désormais partie de DungeonSmart. Vous pouvez désactiver ou supprimer l'addon DungeonSmart-Raids.",
    itIT = "DungeonSmart-Raids ora fa parte di DungeonSmart. Puoi disattivare o eliminare l'addon DungeonSmart-Raids.",
    ptBR = "O DungeonSmart-Raids agora faz parte do DungeonSmart. Você pode desativar ou excluir o addon DungeonSmart-Raids.",
    ruRU = "DungeonSmart-Raids теперь входит в DungeonSmart. Модификацию DungeonSmart-Raids можно отключить или удалить.",
    zhCN = "DungeonSmart-Raids现已并入DungeonSmart。你可以禁用或删除DungeonSmart-Raids插件。",
    zhTW = "DungeonSmart-Raids現已併入DungeonSmart。你可以停用或刪除DungeonSmart-Raids插件。",
    koKR = "DungeonSmart-Raids는 이제 DungeonSmart에 포함되어 있습니다. DungeonSmart-Raids 애드온은 비활성화하거나 삭제해도 됩니다.",
}
if CreateFrame then
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", function(self)
        self:UnregisterAllEvents()
        if not EJ.oldRaidsAddon then return end
        local msg = OLD_RAIDS[GetLocale and GetLocale() or "enUS"] or OLD_RAIDS.enUS
        local line = "|cff33ff99DungeonSmart:|r " .. msg
        if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(line) else print(line) end
    end)
end
