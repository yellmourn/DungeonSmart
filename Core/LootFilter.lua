--[[
    DungeonSmart - Core/LootFilter.lua
    Retail-style loot filters for the Loot tab: by class and by slot.

    An item shows for a class when the class can use it (armor type, weapon
    type, shield, relic, off-hand) and, if the item has primary stats, at least
    one of them is a stat that class wants. A mail piece with only Intellect and
    spell damage shows for Shamans but not Hunters; a plate piece with Strength
    shows for Warriors and Paladins. Items whose stats aren't known yet, and
    items that aren't equipment (tokens, recipes, quest items), always show.
]]

local EJ = DungeonSmart
if not EJ then return end

local F = {}
EJ.LootFilter = F

-- Class order as in the game's class lists.
F.CLASSES = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }

-- Weapon proficiencies (item subclass IDs of class 2, Weapon), as in Classic.
-- 0 1H Axe, 1 2H Axe, 2 Bow, 3 Gun, 4 1H Mace, 5 2H Mace, 6 Polearm,
-- 7 1H Sword, 8 2H Sword, 10 Staff, 13 Fist, 15 Dagger, 16 Thrown, 18 Crossbow, 19 Wand
local function set(...) local t = {} for _, v in ipairs({ ... }) do t[v] = true end return t end
local WEAPONS = {
    WARRIOR = set(0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18),
    PALADIN = set(0, 1, 4, 5, 6, 7, 8),
    HUNTER  = set(0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18),
    ROGUE   = set(2, 3, 4, 7, 13, 15, 16, 18),
    PRIEST  = set(4, 10, 15, 19),
    SHAMAN  = set(0, 1, 4, 5, 10, 13, 15),
    MAGE    = set(7, 10, 15, 19),
    WARLOCK = set(7, 10, 15, 19),
    DRUID   = set(4, 5, 10, 13, 15),
}

-- Armor (item subclass IDs of class 4, Armor): 1 cloth, 2 leather, 3 mail,
-- 4 plate, 6 shield, 7 libram, 8 idol, 9 totem. Like Retail, a class is shown
-- its own armor type; below level 40 mail and plate wearers still used the
-- type beneath it, so those items count too.
local ARMOR = { WARRIOR = 4, PALADIN = 4, HUNTER = 3, SHAMAN = 3, ROGUE = 2, DRUID = 2, PRIEST = 1, MAGE = 1, WARLOCK = 1 }
local SHIELD = set("WARRIOR", "PALADIN", "SHAMAN")
local RELIC = { [7] = "PALADIN", [8] = "DRUID", [9] = "SHAMAN" }
local HOLDABLE = set("PRIEST", "MAGE", "WARLOCK", "DRUID", "SHAMAN", "PALADIN")

-- Which stats make an item worth showing to a class. Physical stats are
-- Strength, Agility and attack power; caster stats are Intellect, Spirit,
-- spell damage and healing, mana regeneration and spell hit/crit. Plain "hit"
-- and "critical strike" count as physical only when the item has no caster
-- stats (in Classic those lines don't help spells, so on caster gear they are
-- there for hybrids). Defense counts for tanks.
local PHYS = set("STR", "AGI", "AP", "RAP")
local CASTER = set("INT", "SPI", "SP", "HEAL", "MP5", "SPELLHIT", "SPELLCRIT")
local WANTS = {
    WARRIOR = { phys = set("STR", "AGI", "AP"), generic = true, def = true },
    ROGUE   = { phys = set("STR", "AGI", "AP"), generic = true },
    HUNTER  = { phys = set("AGI", "AP", "RAP"), generic = true },
    PALADIN = { phys = set("STR", "AP"), generic = true, def = true, caster = set("INT", "SP", "HEAL", "MP5", "SPELLCRIT") },
    SHAMAN  = { phys = set("STR", "AGI", "AP"), generic = true, caster = CASTER },
    DRUID   = { phys = set("STR", "AGI", "AP"), generic = true, def = true, caster = CASTER },
    PRIEST  = { caster = CASTER },
    MAGE    = { caster = set("INT", "SPI", "SP", "SPELLHIT", "SPELLCRIT") },
    WARLOCK = { caster = set("INT", "SPI", "SP", "SPELLHIT", "SPELLCRIT") },
}
local SPELLFX = set("SP", "HEAL", "MP5", "SPELLHIT", "SPELLCRIT")
local PURE_PHYS = set("WARRIOR", "ROGUE", "HUNTER")
local PURE_CASTER = set("PRIEST", "MAGE", "WARLOCK")
local function Wants(cls, tags)
    local w = WANTS[cls]
    local spellfx, phys = false, false
    for t in pairs(tags) do
        if SPELLFX[t] then spellfx = true end
        if PHYS[t] then phys = true end
    end
    -- Spell damage, healing or mana regeneration marks a caster or hybrid
    -- item; physical stats with no spell effect mark a fighter's item.
    if PURE_PHYS[cls] and spellfx then return false end
    if PURE_CASTER[cls] and phys and not spellfx then return false end
    local hasCaster = false
    for t in pairs(tags) do
        if CASTER[t] then hasCaster = true end
        if w.phys and w.phys[t] then return true end
        if w.caster and w.caster[t] then return true end
        if w.def and t == "DEF" then return true end
    end
    if w.generic and not hasCaster and (tags.HIT or tags.CRIT) then return true end
    return false
end

-- Slot filter: retail's slot list. Equip locations map to one or more slots.
F.SLOTS = { "HEAD", "NECK", "SHOULDER", "BACK", "CHEST", "WRIST", "HAND", "WAIST", "LEGS", "FEET",
            "MAINHAND", "OFFHAND", "RANGED", "FINGER", "TRINKET", "OTHER" }
F.SLOT_LABEL = {
    HEAD = "INVTYPE_HEAD", NECK = "INVTYPE_NECK", SHOULDER = "INVTYPE_SHOULDER", BACK = "INVTYPE_CLOAK",
    CHEST = "INVTYPE_CHEST", WRIST = "INVTYPE_WRIST", HAND = "INVTYPE_HAND", WAIST = "INVTYPE_WAIST",
    LEGS = "INVTYPE_LEGS", FEET = "INVTYPE_FEET", MAINHAND = "INVTYPE_WEAPONMAINHAND",
    OFFHAND = "INVTYPE_WEAPONOFFHAND", RANGED = "INVTYPE_RANGED", FINGER = "INVTYPE_FINGER",
    TRINKET = "INVTYPE_TRINKET",
}
local EQUIP_SLOTS = {
    INVTYPE_HEAD = { "HEAD" }, INVTYPE_NECK = { "NECK" }, INVTYPE_SHOULDER = { "SHOULDER" },
    INVTYPE_CLOAK = { "BACK" }, INVTYPE_CHEST = { "CHEST" }, INVTYPE_ROBE = { "CHEST" },
    INVTYPE_WRIST = { "WRIST" }, INVTYPE_HAND = { "HAND" }, INVTYPE_WAIST = { "WAIST" },
    INVTYPE_LEGS = { "LEGS" }, INVTYPE_FEET = { "FEET" }, INVTYPE_FINGER = { "FINGER" },
    INVTYPE_TRINKET = { "TRINKET" },
    INVTYPE_WEAPON = { "MAINHAND", "OFFHAND" }, INVTYPE_2HWEAPON = { "MAINHAND" },
    INVTYPE_WEAPONMAINHAND = { "MAINHAND" }, INVTYPE_WEAPONOFFHAND = { "OFFHAND" },
    INVTYPE_SHIELD = { "OFFHAND" }, INVTYPE_HOLDABLE = { "OFFHAND" },
    INVTYPE_RANGED = { "RANGED" }, INVTYPE_RANGEDRIGHT = { "RANGED" }, INVTYPE_THROWN = { "RANGED" },
    INVTYPE_RELIC = { "RANGED" },
}

local function Instant(id)
    if not id then return end
    if C_Item and C_Item.GetItemInfoInstant then return C_Item.GetItemInfoInstant(id) end
    if GetItemInfoInstant then return GetItemInfoInstant(id) end
end

-- Stat tags from GetItemStats keys (language independent).
local function TagKey(k, tags)
    if k:find("STAMINA") or k:find("ARMOR") or k:find("RESIST") then return end
    if k:find("STRENGTH") then tags.STR = true
    elseif k:find("AGILITY") then tags.AGI = true
    elseif k:find("INTELLECT") then tags.INT = true
    elseif k:find("SPIRIT") then tags.SPI = true
    elseif k:find("HEAL") then tags.HEAL = true
    elseif k:find("SPELL") and k:find("CRIT") then tags.SPELLCRIT = true
    elseif k:find("SPELL") and k:find("HIT") then tags.SPELLHIT = true
    elseif k:find("SPELL") or k:find("DAMAGE_DONE") then tags.SP = true
    elseif k:find("RANGED_ATTACK_POWER") then tags.RAP = true
    elseif k:find("ATTACK_POWER") then tags.AP = true
    elseif k:find("POWER_REGEN0") or k:find("MANA_REGEN") then tags.MP5 = true
    elseif k:find("DEFENSE") or k:find("DODGE") or k:find("PARRY") or k:find("BLOCK") then tags.DEF = true
    elseif k:find("CRIT") then tags.CRIT = true
    elseif k:find("HIT") then tags.HIT = true
    end
end

-- English tooltip fallback for "Equip:" effects GetItemStats may not report.
local EQUIP_WORDS = {
    { "healing done by", "HEAL" }, { "healing spells", "HEAL" },
    { "damage and healing done by magical spells", "SP" }, { "damage done by", "SP" },
    { "critical strike with spells", "SPELLCRIT" }, { "hit with spells", "SPELLHIT" },
    { "ranged attack power", "RAP" }, { "attack power", "AP" },
    { "mana per 5", "MP5" }, { "mana every 5", "MP5" },
    { "defense rating", "DEF" }, { "increased defense", "DEF" }, { "dodge", "DEF" }, { "parry", "DEF" },
    { "block", "DEF" }, { "critical strike", "CRIT" }, { "chance to hit", "HIT" },
}
local function TooltipTags(id, tags)
    if not (C_TooltipInfo and C_TooltipInfo.GetItemByID) then return end
    local ok, data = pcall(C_TooltipInfo.GetItemByID, id)
    if not ok or not data or not data.lines then return end
    for _, line in ipairs(data.lines) do
        local t = line.leftText and line.leftText:lower()
        if t and (t:find("^equip") or t:find("^use")) then
            for _, w in ipairs(EQUIP_WORDS) do
                if t:find(w[1], 1, true) then tags[w[2]] = true break end
            end
        end
    end
end

local statCache = {}
-- Returns a set of stat tags, false for "no primary stats", or nil when unknown.
local function ItemTags(id)
    local c = statCache[id]
    if c ~= nil then return c end
    -- Stats read from every item's tooltip on Wowhead (Data/LootStats.lua).
    local shipped = EJ.lootStats and EJ.lootStats[id]
    if shipped then
        local tags = {}
        for t in (shipped:match("^[^|]*") or ""):gmatch("[^.]+") do tags[t] = true end
        if next(tags) == nil then tags = false end
        statCache[id] = tags
        return tags
    end
    local link = select(2, (C_Item and C_Item.GetItemInfo or GetItemInfo)(id))
    if not link then return nil end
    local tags = {}
    local stats = (C_Item and C_Item.GetItemStats and C_Item.GetItemStats(link)) or (GetItemStats and GetItemStats(link))
    if stats then for k in pairs(stats) do TagKey(k, tags) end end
    local loc = GetLocale and GetLocale() or "enUS"
    if loc == "enUS" or loc == "enGB" then TooltipTags(id, tags) end
    if next(tags) == nil then tags = false end
    statCache[id] = tags
    return tags
end

function F.PlayerClass()
    if not UnitClass then return end
    local _, cls = UnitClass("player")
    return cls
end

-- Class-restricted items (tier tokens and set pieces). Forever's tier tokens
-- come in three groups, as on Wowhead: Warden, Sentinel and Harbinger.
local WARDEN, SENTINEL, HARBINGER = set("HUNTER", "MAGE", "DRUID"), set("PALADIN", "ROGUE", "PRIEST"), set("WARRIOR", "SHAMAN", "WARLOCK")
local TOKENS = {
    [279028] = WARDEN, [279029] = SENTINEL, [279030] = HARBINGER, -- Corrupted Pauldrons
    [279031] = WARDEN, [279032] = SENTINEL, [279033] = HARBINGER, -- Corrupted Helm
    [279040] = WARDEN, [279041] = SENTINEL, [279042] = HARBINGER, -- Corrupted Boots
    [279024] = WARDEN, [279025] = SENTINEL, [279026] = HARBINGER, -- Corrupted Chestguard
    [279034] = WARDEN, [279035] = SENTINEL, [279036] = HARBINGER, -- Corrupted Gloves
    [279037] = WARDEN, [279038] = SENTINEL, [279039] = HARBINGER, -- Corrupted Leggings
}
local TOKEN_WORDS = { Warden = WARDEN, Sentinel = SENTINEL, Harbinger = HARBINGER }

-- Any other item with a "Classes:" line in its tooltip (read in the
-- client's language, using its own class names).
local classesCache = {}
local function TooltipClasses(id)
    local c = classesCache[id]
    if c ~= nil then return c or nil end
    if not (C_TooltipInfo and C_TooltipInfo.GetItemByID and ITEM_CLASSES_ALLOWED) then return nil end
    if not (C_Item and C_Item.GetItemInfo or GetItemInfo)(id) then return nil end -- not loaded yet
    local ok, data = pcall(C_TooltipInfo.GetItemByID, id)
    if not ok or not data or not data.lines then return nil end
    local prefix = ITEM_CLASSES_ALLOWED:gsub("%%s.*", "")
    local found = false
    for _, line in ipairs(data.lines) do
        local t = line.leftText
        if t and prefix ~= "" and t:sub(1, #prefix) == prefix then
            found = {}
            local list = t:sub(#prefix + 1)
            for _, cls in ipairs(F.CLASSES) do
                local n1 = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[cls]
                local n2 = LOCALIZED_CLASS_NAMES_FEMALE and LOCALIZED_CLASS_NAMES_FEMALE[cls]
                if (n1 and list:find(n1, 1, true)) or (n2 and list:find(n2, 1, true)) then found[cls] = true end
            end
            if next(found) == nil then found = false end
            break
        end
    end
    classesCache[id] = found
    return found or nil
end

local CLASS_WORDS = { Warrior = "WARRIOR", Paladin = "PALADIN", Hunter = "HUNTER", Rogue = "ROGUE", Priest = "PRIEST",
    Shaman = "SHAMAN", Mage = "MAGE", Warlock = "WARLOCK", Druid = "DRUID" }
local shippedClasses = {}
local function ShippedClasses(id)
    local v = EJ.lootStats and EJ.lootStats[id]
    local list = v and v:match("|(.+)$")
    if not list then return nil end
    local c = shippedClasses[id]
    if c then return c end
    c = {}
    for w in list:gmatch("[^,]+") do if CLASS_WORDS[w] then c[CLASS_WORDS[w]] = true end end
    shippedClasses[id] = c
    return c
end

function F.ClassesFor(id, name)
    local t = TOKENS[id] or ShippedClasses(id) or TooltipClasses(id)
    if t then return t end
    if name and name:find("^Corrupted ") then
        for w, set in pairs(TOKEN_WORDS) do
            if name:find(" of the " .. w .. "$") then return set end
        end
    end
end

-- true if the item should show for this class ("ALL" shows everything).
function F.ForClass(id, cls, name)
    if not cls or cls == "ALL" or not id then return true end
    local only = F.ClassesFor(id, name)
    if only then return only[cls] and true or false end
    local _, _, _, equipLoc, _, classID, subID = Instant(id)
    if not classID then return true end
    if classID == 2 then
        local w = WEAPONS[cls]
        if not (w and w[subID]) then return false end
    elseif classID == 4 then
        if subID == 6 then
            if not SHIELD[cls] then return false end
        elseif RELIC[subID] then
            return RELIC[subID] == cls
        elseif subID >= 1 and subID <= 4 and equipLoc ~= "INVTYPE_CLOAK" then
            local best = ARMOR[cls]
            if subID ~= best then
                -- below level 40, mail and plate wearers used the next type down
                local reqLevel = select(5, (C_Item and C_Item.GetItemInfo or GetItemInfo)(id))
                if not (best >= 3 and subID == best - 1 and reqLevel and reqLevel > 0 and reqLevel < 40) then
                    return false
                end
            end
        elseif equipLoc == "INVTYPE_HOLDABLE" and not HOLDABLE[cls] then
            return false
        end
    else
        return true -- not equipment
    end
    local tags = ItemTags(id)
    if not tags then return true end -- unknown yet, or no primary stats
    return Wants(cls, tags)
end

-- true if the item fits the slot filter ("ALL" shows everything).
function F.ForSlot(id, slot)
    if not slot or slot == "ALL" then return true end
    local equipLoc = id and select(4, Instant(id))
    local slots = equipLoc and EQUIP_SLOTS[equipLoc]
    if not slots then return slot == "OTHER" end
    for _, s in ipairs(slots) do if s == slot then return true end end
    return false
end

function F.Forget(id) statCache[id] = nil end
