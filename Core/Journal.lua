--[[
    DungeonSmart - Core/Journal.lua

    A recreation of the retail (Midnight) Adventure Guide / Encounter Journal
    window for World of Warcraft: Forever. It is built from the same Blizzard
    textures and shared templates that the retail journal uses (the Forever
    client ships them), laid out with the retail journal's own sizes and
    offsets.

    Every addon in the DungeonSmart family ships this file. Each copy offers to
    build the window; at PLAYER_LOGIN the copy with the highest CORE_VERSION
    builds it once, after every addon has registered its data.
]]

local addonName = ...
local CORE_VERSION = 3

local EJ = DungeonSmart
if not EJ then return end

local function Build()
    ---------------------------------------------------------------------------
    -- Constants & helpers
    ---------------------------------------------------------------------------
    local EJTEX  = "Interface\\EncounterJournal\\UI-EncounterJournalTextures"
    local EJTILE = "Interface\\EncounterJournal\\UI-EncounterJournalTextures_Tile"
    local EJDIR  = "Interface\\EncounterJournal\\"
    local BROWN  = { 0.25, 0.1484375, 0.02 }
    local TITLE  = { 0.902, 0.788, 0.671 }
    local BOSSTXT = { 0.827, 0.659, 0.463 }

    local L = {
        TITLE        = "Dungeon Journal",
        DUNGEONS     = DUNGEONS or "Dungeons",
        RAIDS        = RAIDS or "Raids",
        HOME         = HOME or "Home",
        OVERVIEW     = OVERVIEW or "Overview",
        LOOT         = LOOT_NOUN or "Loot",
        ABILITIES    = ABILITIES or "Abilities",
        MODEL        = MODEL or "Model",
        SHOW_MAP     = "Show Map Pin",       -- world map waypoint
        SHOW_DUNGEON_MAP = "Show Map",       -- the dungeon's own map
        MAP          = "Map",
        MAP_HINT     = "Mouse wheel: zoom    Drag: move    Right-click: reset",
        OPTIONS      = "Options",
        ALL          = "All Dungeons",
        CLASSIC      = "Classic",
        NEW          = "New in Forever",
        SPELUNKER_NOVICE      = "Novice Spelunker",
        SPELUNKER_EXPERIENCED = "Experienced Spelunker",
        SPELUNKER_MASTER      = "Master Spelunker",
        LEVELS       = "Levels %d-%d",
        LEVEL        = "Level %d",
        PLAYERS      = "%d Players",
        PRELIM_RAID  = "Encounter information for this raid is preliminary and may change.",
        NEW_TAG      = "New in WoW: Forever",
        QUEST_ITEM   = ITEM_BIND_QUEST or "Quest Item",
        DROP         = "%s%% drop chance",
        DROP_SHORT   = "%s%%",
        UNKNOWN_DROP = "Drop chance unknown",
        LOOT_ALL_CLASSES = ALL_CLASSES or "All Classes",
        LOOT_ALL_SLOTS = ALL_INVENTORY_SLOTS or "All Slots",
        LOOT_OTHER   = OTHER or "Other",
        LOOT_NONE    = "No loot matches this filter.",
        NO_BOSSES    = "Encounters for this dungeon have not been added yet.",
        PRELIM       = "Encounter information for this dungeon is preliminary and may change.",
        MODEL_HINT   = "Target or mouse over this boss in game to add its model.",
        NO_ABILITIES = "No ability information yet.",
        SHARED       = "Shared",
        TANKS        = "Tanks",
        HEALERS      = "Healers",
        DAMAGE       = "Damage Dealers",
        DROPS_FROM   = BOSS_INFO_STRING or "Boss: %s",
        SEARCH       = SEARCH or "Search",
        LOCATION     = "Location: %s",
        WING         = "Wing: %s",
        RAID_TITLE   = "Raid Journal",
        FLAGS = { "Tank Alert", "Damage Dealer Alert", "Healer Alert", "Heroic Difficulty", "Deadly",
            "Important", "Interruptible", "Magic Effect", "Curse Effect", "Poison Effect", "Disease Effect", "Enrage" },
        OPT_JOURNAL  = "Journal",
        OPT_WINDOW   = "Window",
        OPT_NEW      = "Highlight new Forever dungeons",
        OPT_NEW_TIP  = "Show the \"New\" tag on dungeons that are new in WoW: Forever.",
        OPT_DROPS    = "Show drop chances",
        OPT_DROPS_TIP = "Show each item's drop chance in the loot list and its tooltip.",
        OPT_CURRENT  = "Open to the dungeon you are in",
        OPT_CURRENT_TIP = "When you open the journal inside a dungeon, go straight to that dungeon's page.",
        OPT_REMEMBER = "Reopen where you left off",
        OPT_REMEMBER_TIP = "After a reload or logging in, open the journal on the last dungeon or boss you viewed.",
        OPT_FIT      = "Fit models in the Model tab",
        OPT_FIT_TIP  = "Zoom the Model tab out so large bosses fit inside the frame. Turn this off to use the game's standard model view.",
        OPT_SORT     = "Sort dungeons by:",
        SORT_LEVEL   = "Level Range",
        SORT_NAME    = "Alphabetical",
        OPT_MINIMAP  = "Show minimap button",
        OPT_MINIMAP_TIP = "Show the DungeonSmart button on the minimap. Also: /ds minimap",
        OPT_ESC      = "Close with Escape",
        OPT_ESC_TIP  = "Close the journal when you press Escape.",
        OPT_LOCK     = "Lock window position",
        OPT_LOCK_TIP = "Stop the journal from being dragged by its title bar.",
        OPT_SCALE    = "Window scale:",
        OPT_RESET    = "Reset Window Position",
        TT_LEFT      = "Left-click: show or hide the journal",
        TT_RIGHT     = "Right-click: switch to %s",
        TT_MINIMAP   = "/ds minimap: show or hide this icon",
        BIND_TOGGLE  = "Toggle Dungeon Journal",
        BIND_TOGGLE_RAIDS = "Toggle Raid Journal",
        MINIMAP_SHOWN = "minimap icon shown. Type /ds minimap to toggle it.",
        MINIMAP_HIDDEN = "minimap icon hidden. Type /ds minimap to toggle it.",
        HELP_HEADER  = "DungeonSmart commands:",
        HELP_ARG     = "<dungeon name>",
        HELP_TOGGLE  = "show or hide the journal",
        HELP_OPEN    = "open a dungeon (partial names work)",
        HELP_RAID    = "open the raid journal",
        HELP_MINIMAP = "show or hide the minimap icon",
        HELP_RESET   = "move the journal back to the center of the screen",
        HELP_HELP    = "show this list",
        WING_GRAVEYARD = "Graveyard",
        WING_LIBRARY = "Library",
        WING_ARMORY  = "Armory",
        WING_CATHEDRAL = "Cathedral",
        RARE         = "(Rare)",
        WING_WARPWOOD = "Warpwood Quarter",
        WING_CAPITAL = "Capital Gardens",
        WING_GORDOK  = "Gordok Commons",
        WING_MAIN_GATE = "Main Gate",
        WING_SERVICE = "Service Entrance",
        LOWER        = "Lower %s",
        UPPER        = "Upper %s",
    }

    -- Interface text in the player's language (Locales/Locales.lua).
    local LOCALE = GetLocale and GetLocale() or "enUS"
    local ENGLISH = (LOCALE == "enUS" or LOCALE == "enGB")
    do
        local tr = EJ.locales and EJ.locales[LOCALE]
        if tr then for k, v in pairs(tr) do L[k] = v end end
    end
    EJ.L = L

    -- Texture regions from Blizzard_EncounterJournal.xml / SharedUIPanelTemplates.xml
    -- { file, width, height, left, right, top, bottom, horizTile }
    local TEX = {
        BossBtnUp      = { EJTEX, 325, 55, 0.00195313, 0.63671875, 0.21386719, 0.26757813 },
        BossBtnDown    = { EJTEX, 325, 55, 0.00195313, 0.63671875, 0.10253906, 0.15625000 },
        BossBtnHi      = { EJTEX, 325, 55, 0.00195313, 0.63671875, 0.15820313, 0.21191406 },
        DungeonUp      = { EJTEX, 174, 96, 0.00195313, 0.34179688, 0.42871094, 0.52246094 },
        DungeonDown    = { EJTEX, 174, 96, 0.00195313, 0.34179688, 0.33300781, 0.42675781 },
        DungeonHi      = { EJTEX, 174, 96, 0.34570313, 0.68554688, 0.33300781, 0.42675781 },
        DungeonNameBg  = { EJTEX, 256, 64, 0.34570313, 0.84570313, 0.42871094, 0.49121094 },
        BossModelBtn   = { EJTEX, 64, 61, 0.50585938, 0.63085938, 0.02246094, 0.08203125 },
        TabUnsel       = { EJTEX, 63, 57, 0.25585938, 0.37890625, 0.90332031, 0.95898438 },
        TabSel         = { EJTEX, 63, 57, 0.12890625, 0.25195313, 0.90332031, 0.95898438 },
        TabHi          = { EJTEX, 63, 57, 0.00195313, 0.12500000, 0.90332031, 0.95898438 },
        TabBossSel     = { EJTEX, 48, 43, 0.90234375, 0.99609375, 0.26953125, 0.31152344 },
        TabBossUnsel   = { EJTEX, 48, 43, 0.85546875, 0.94921875, 0.52441406, 0.56640625 },
        TabLootSel     = { EJTEX, 48, 43, 0.63281250, 0.72656250, 0.61816406, 0.66015625 },
        TabLootUnsel   = { EJTEX, 48, 43, 0.73046875, 0.82421875, 0.61816406, 0.66015625 },
        TabAbilSel     = { EJTEX, 48, 43, 0.806640625, 0.8984375, 0.70703125, 0.748046875 },
        TabAbilUnsel   = { EJTEX, 48, 43, 0.904296875, 0.99609375, 0.70703125, 0.748046875 },
        TabModelSel    = { EJTEX, 48, 43, 0.8046875, 0.900390625, 0.662109375, 0.705078125 },
        TabModelUnsel  = { EJTEX, 48, 43, 0.90234375, 1, 0.662109375, 0.705078125 },
        LeftPageHeader = { EJTEX, 386, 39, 0, 0.755859375, 0.9599609375, 1 },
        RightPageHeader= { EJTEX, 386, 39, 0.755859375, 0, 0.9599609375, 1 },
        HeaderOverview = { EJTEX, 327, 30, 0.359375, 0.99609375, 0.8525390625, 0.880859375 },
        LootFrame      = { EJTEX, 321, 45, 0.00195313, 0.62890625, 0.61816406, 0.66210938 },
        DungeonLoot    = { EJTEX, 369, 64, 0.00195313, 0.72265625, 0.52441406, 0.58691406 },
        BossNameShadow = { EJTEX, 395, 63, 0.00195313, 0.77343750, 0.26953125, 0.33105469 },
        ShowMapBG      = { EJTEX, 171, 50, 0.00195313, 0.33593750, 0.85253906, 0.90136719 },
        CreatureFrameSm= { EJTEX, 45, 44, 0.72656250, 0.81445313, 0.02246094, 0.06542969 },
        HdrUpL         = { EJTEX, 64, 29, 0.84960938, 0.97460938, 0.49023438, 0.51855469 },
        HdrUpR         = { EJTEX, 64, 29, 0.72656250, 0.85156250, 0.52441406, 0.55273438 },
        HdrUpM         = { EJTILE, 64, 29, 0, 1, 0.34375000, 0.40039063, true },
        HdrExpL        = { EJTEX, 64, 29, 0.81445313, 0.93945313, 0.39453125, 0.42285156 },
        HdrExpR        = { EJTEX, 64, 29, 0.34570313, 0.47070313, 0.49316406, 0.52148438 },
        HdrExpM        = { EJTILE, 64, 29, 0, 1, 0.22265625, 0.27929688, true },
        HdrHiL         = { EJTEX, 64, 29, 0.74218750, 0.86718750, 0.15820313, 0.18652344 },
        HdrHiR         = { EJTEX, 64, 29, 0.87109375, 0.99609375, 0.15820313, 0.18652344 },
        HdrHiM         = { EJTILE, 64, 29, 0, 1, 0.46484375, 0.52148438, true },
        AbilityTextBG  = { EJTEX, 256, 80, 0.00195313, 0.50195313, 0.02246094, 0.10058594 },
        AbilityTextBot = { EJTEX, 243, 9, 0.04492188, 0.51953125, 0.00097656, 0.00976563 },
        Bullet         = { EJTEX, 13, 13, 0.974609375, 1.0, 0.7509765625, 0.763671875 },
    }

    local function SetTex(tex, key, noSize)
        local d = TEX[key]
        if d[8] then
            tex:SetTexture(d[1], "REPEAT", "CLAMP")
            tex:SetHorizTile(true)
        else
            tex:SetTexture(d[1])
        end
        tex:SetTexCoord(d[4], d[5], d[6], d[7])
        if not noSize then tex:SetSize(d[2], d[3]) end
        return tex
    end

    local function NewTex(parent, layer, key, sublevel)
        local t = parent:CreateTexture(nil, layer or "ARTWORK", nil, sublevel)
        return SetTex(t, key)
    end

    local function SetButtonTex(button, normal, pushed, highlight, disabled)
        if normal then
            button:SetNormalTexture(TEX[normal][1])
            local t = button:GetNormalTexture(); SetTex(t, normal, true); t:SetAllPoints()
        end
        if pushed then
            button:SetPushedTexture(TEX[pushed][1])
            local t = button:GetPushedTexture(); SetTex(t, pushed, true); t:SetAllPoints()
        end
        if highlight then
            button:SetHighlightTexture(TEX[highlight][1], "ADD")
            local t = button:GetHighlightTexture(); SetTex(t, highlight, true); t:SetAllPoints()
        end
        if disabled then
            button:SetDisabledTexture(TEX[disabled][1])
            local t = button:GetDisabledTexture(); SetTex(t, disabled, true); t:SetAllPoints()
        end
    end

    local function PlaySnd(name)
        if SOUNDKIT and SOUNDKIT[name] then PlaySound(SOUNDKIT[name]) end
    end

    -- File existence probe (GetFileIDFromPath returns nil for files the client doesn't have)
    local function FileExists(path)
        if not path then return false end
        if type(path) == "number" then return true end
        if GetFileIDFromPath then
            local ok, id = pcall(GetFileIDFromPath, path)
            return ok and id ~= nil
        end
        return false
    end

    local function AtlasExists(atlas)
        return C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(atlas) ~= nil
    end

    local function FindArt(inst, prefix)
        for _, key in ipairs(inst.art or { inst.key }) do
            local path = EJDIR .. prefix .. key
            if FileExists(path) then return path end
        end
    end

    local QUALITY_FALLBACK = {
        [0] = { 0.62, 0.62, 0.62 }, [1] = { 1, 1, 1 }, [2] = { 0.12, 1, 0 },
        [3] = { 0, 0.44, 0.87 },    [4] = { 0.64, 0.21, 0.93 }, [5] = { 1, 0.5, 0 },
    }
    local function QualityColor(q)
        q = q or 1
        if C_Item and C_Item.GetItemQualityColor then
            local ok, r, g, b = pcall(C_Item.GetItemQualityColor, q)
            if ok and r then return r, g, b end
        end
        local c = QUALITY_FALLBACK[q] or QUALITY_FALLBACK[1]
        return c[1], c[2], c[3]
    end

    local function FormatDrop(drop)
        if not drop then return nil end
        local str = string.format("%.1f", drop):gsub("%.0$", "")
        return str
    end

    local function IsSecret(v)
        return issecretvalue and issecretvalue(v)
    end

    local function Normalize(s)
        if not s then return "" end
        -- Letters, digits and any non-ASCII text (Cyrillic, Chinese, Korean) count.
        s = s:lower():gsub("^the ", ""):gsub("[%s%p]", "")
        return s
    end

    ---------------------------------------------------------------------------
    -- Names in the player's language. Data files are written in English; on
    -- other clients the dungeon, boss and creature names come from the
    -- addon's own tables (Locales/Text_*.lua), since WoW: Forever has no
    -- in-game Dungeon Journal. Client map names are only a fallback.
    ---------------------------------------------------------------------------
    local WING_WORDS = {
        ["Graveyard"] = "WING_GRAVEYARD", ["Library"] = "WING_LIBRARY", ["Armory"] = "WING_ARMORY",
        ["Cathedral"] = "WING_CATHEDRAL", ["Warpwood Quarter"] = "WING_WARPWOOD", ["Capital Gardens"] = "WING_CAPITAL",
        ["Gordok Commons"] = "WING_GORDOK", ["Main Gate"] = "WING_MAIN_GATE", ["Service Entrance"] = "WING_SERVICE",
    }
    -- Journal text and names in the player's language (Locales/Text_*.lua).
    -- WoW: Forever has no in-game Dungeon Journal, so the addon ships its own
    -- translations; anything missing stays in English.
    local TEXT_L = (not ENGLISH) and EJ.textL or nil
    local NAME_L = (not ENGLISH) and EJ.nameL or nil
    local SpellName = function(id)
        if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
        if GetSpellInfo then return (GetSpellInfo(id)) end
    end
    local txCache = {}
    local function TX(s)
        if not TEXT_L or type(s) ~= "string" or s == "" then return s end
        local hit = txCache[s]
        if hit then return hit end
        local out = TEXT_L[s] or s
        -- Spell links keep their id; show the client's own spell name.
        out = out:gsub("|Hspell:(%d+)|h%[([^%]]*)%]|h", function(id, n)
            local ok, ln = pcall(SpellName, tonumber(id))
            return "|Hspell:" .. id .. "|h[" .. ((ok and ln and ln ~= "") and ln or n) .. "]|h"
        end)
        txCache[s] = out
        return out
    end
    local function NX(n)
        if not NAME_L or type(n) ~= "string" then return n end
        local v = NAME_L[n]
        if v then return v end
        local base = n:match("^(.-) %(Rare%)$")
        if base then return (NAME_L[base] or base) .. " " .. L.RARE end
        return n
    end
    EJ.TX, EJ.NX = TX, NX
    local function IName(inst)
        if not inst then return "" end
        if inst.locName then return inst.locName end
        if NAME_L and NAME_L[inst.name] then return NAME_L[inst.name] end
        return inst.name or ""
    end
    local function BName(boss)
        if not boss then return "" end
        if boss.locName then return boss.locName end
        if not ENGLISH then return NX(boss.name) end
        return boss.name
    end

    -- The client's name for a dungeon map (only maps of the dungeon type,
    -- so a raid drawn on a zone map keeps its own name).
    local function MapName(uiMap)
        if not (uiMap and C_Map and C_Map.GetMapInfo) then return nil end
        local ok, info = pcall(C_Map.GetMapInfo, uiMap)
        if not (ok and info and info.name and info.name ~= "") then return nil end
        local dungeonType = Enum and Enum.UIMapType and Enum.UIMapType.Dungeon or 4
        if info.mapType ~= dungeonType then return nil end
        return info.name
    end
    local function LocalizeInstanceNames()
        if ENGLISH then return end
        for key, inst in pairs(EJ.instances) do
            -- The zone the entrance is in, in the client's language.
            if inst.zone and not inst.locZone and inst.map and C_Map and C_Map.GetMapInfo then
                local ok, info = pcall(C_Map.GetMapInfo, inst.map)
                if ok and info and info.name and info.name ~= "" then inst.locZone = info.name end
            end
            if not inst.locName and NAME_L and NAME_L[inst.name] then inst.locName = NAME_L[inst.name] end
            if not inst.locName then
                local maps = EJ.maps and EJ.maps[key]
                local floor1 = maps and maps.floors and maps.floors[1]
                local name = MapName(floor1 and floor1.uiMap)
                if name then
                    local base, wing = inst.name:match("^(.-) %- (.+)$")
                    local pos = inst.name:match("^(Lower) ") or inst.name:match("^(Upper) ")
                    if wing then
                        -- "Dire Maul - Capital Gardens": the client's dungeon name plus the wing.
                        local k = WING_WORDS[wing]
                        name = k and (name .. " - " .. L[k]) or nil
                    elseif pos then
                        name = string.format(pos == "Lower" and L.LOWER or L.UPPER, name)
                    end
                end
                if name then inst.locName = name end
            end
        end
    end

    ---------------------------------------------------------------------------
    -- Saved settings
    ---------------------------------------------------------------------------
    DungeonSmartDB = DungeonSmartDB or {}
    local db = DungeonSmartDB
    db.npc = db.npc or {}
    db.display = db.display or {}
    db.minimap = db.minimap or { minimapPos = 200 }
    db.mapFloor = db.mapFloor or {}
    db.opt = db.opt or {}
    local OPT_DEFAULTS = {
        newHighlight = true,   -- "New" tag on Forever dungeons
        showDrops    = true,   -- drop chances in the loot list and tooltips
        escClose     = true,   -- Escape closes the journal
        lock         = false,  -- lock the window position
        openCurrent  = true,   -- open to the dungeon you are in
        rememberLast = false,  -- reopen to the last dungeon/boss viewed
        scale        = 1,
        sortBy       = "level", -- dungeon list order: "level" or "name"
        fitModels    = true,    -- Model tab: zoom out so the whole model fits
        lootClass    = "PLAYER", -- Loot tab class filter: "PLAYER", "ALL" or a class
        lootSlot     = "ALL",    -- Loot tab slot filter
    }
    for k, v in pairs(OPT_DEFAULTS) do
        if db.opt[k] == nil then db.opt[k] = v end
    end
    local opt = db.opt

    ---------------------------------------------------------------------------
    -- Optional enrichment from the client's own Encounter Journal database.
    -- If the Forever client carries journal entries for these instances, use
    -- Blizzard's art, boss portraits and creature models for them.
    ---------------------------------------------------------------------------
    local enriched = false
    local function Enrich()
        if enriched then return end
        enriched = true
        LocalizeInstanceNames()
        if not (EJ_GetNumTiers and EJ_SelectTier and EJ_GetInstanceByIndex and EJ_GetEncounterInfoByIndex) then return end

        -- One journal name can match several DungeonSmart instances (the four
        -- Scarlet Monastery wings all share the client's "Scarlet Monastery").
        local byName = {}
        local function addName(n, inst)
            n = Normalize(n)
            local list = byName[n]
            if not list then list = {}; byName[n] = list end
            for _, x in ipairs(list) do if x == inst then return end end
            list[#list + 1] = inst
        end
        for _, inst in pairs(EJ.instances) do
            addName(inst.name, inst)
            if inst.locName then addName(inst.locName, inst); addName(inst.locName:gsub(" %- .*$", ""), inst) end
            addName(inst.key, inst)
            if inst.art then for _, a in ipairs(inst.art) do addName(a, inst) end end
        end

        pcall(function()
            local numTiers = EJ_GetNumTiers() or 0
            for tier = 1, numTiers do
                EJ_SelectTier(tier)
                for _, isRaid in ipairs({ false, true }) do
                    local i = 1
                    while i < 200 do
                        local instanceID, name, description, bgImage, buttonImage, loreImage, _, mapID = EJ_GetInstanceByIndex(i, isRaid)
                        if not instanceID then break end
                        for _, inst in ipairs(byName[Normalize(name)] or {}) do
                        if not inst.ej then
                            inst.ej = { id = instanceID, bg = bgImage, button = buttonImage, lore = loreImage, mapID = mapID, desc = description }
                            if not ENGLISH and name and not inst.locName and not inst.name:find(" %- ") then inst.locName = name end
                            local bossByName, bossByDisplay = {}, {}
                            for _, boss in ipairs(inst.bosses) do
                                bossByName[Normalize(boss.name)] = boss
                                if boss.display then bossByDisplay[boss.display] = boss end
                                if boss.creatures then
                                    for _, c in ipairs(boss.creatures) do
                                        local d = c[3] or c.display
                                        if d and not bossByDisplay[d] then bossByDisplay[d] = boss end
                                    end
                                end
                            end
                            local j = 1
                            while j < 50 do
                                local bname, bdesc, encounterID = EJ_GetEncounterInfoByIndex(j, instanceID)
                                if not encounterID then break end
                                local boss = bossByName[Normalize(bname)]
                                if not boss and EJ_GetCreatureInfo then
                                    -- Other languages: the same boss, found by its model.
                                    local _, _, _, d = EJ_GetCreatureInfo(1, encounterID)
                                    boss = d and bossByDisplay[d]
                                    if boss and boss.ej then boss = nil end
                                end
                                if boss then
                                    boss.ej = { id = encounterID, desc = bdesc }
                                    if not ENGLISH and not NAME_L and bname and bname ~= "" then boss.locName = bname end
                                    if EJ_GetCreatureInfo then
                                        local _, _, _, displayInfo, iconImage = EJ_GetCreatureInfo(1, encounterID)
                                        boss.ej.display = displayInfo
                                        boss.ej.icon = iconImage
                                        -- Every creature in the encounter (The Seven, Ring of Law...).
                                        local list = {}
                                        for c = 1, 12 do
                                            local cid, cname, _, cdisplay, cicon = EJ_GetCreatureInfo(c, encounterID)
                                            if not cid then break end
                                            list[#list + 1] = { name = cname, display = cdisplay, icon = cicon }
                                        end
                                        boss.ej.creatures = list
                                    end
                                end
                                j = j + 1
                            end
                        end
                        end
                        i = i + 1
                    end
                end
            end
        end)
    end

    -- Art helpers return texture, left, right, top, bottom.
    -- Loading screens (new Forever dungeons) are 2:1 images, cropped to fit.
    local BUTTON_COORDS = { 0, 0.68359375, 0, 0.7421875 }

    -- Forever loading screens are 2992x1684 files whose picture sits in a
    -- full-width band (rows 16.1%-84.4%) between transparent letterbox bars.
    local LOAD_TOP, LOAD_BOTTOM, LOAD_ASPECT = 0.166, 0.839, 2992 / 1684
    local function LoadingCoords(frameW, frameH)
        local bandH = LOAD_BOTTOM - LOAD_TOP
        local width = (frameW / frameH) * bandH / LOAD_ASPECT
        if width > 1 then -- frame is wider than the picture: trim height instead
            local h = bandH / width
            local top = LOAD_TOP + (bandH - h) / 2
            return 0, 1, top, top + h
        end
        local left = (1 - width) / 2
        return left, left + width, LOAD_TOP, LOAD_BOTTOM
    end
    local LORE_COORDS   = { 0, 0.7617187, 0, 0.65625 }
    local function InstanceButtonArt(inst)
        if inst.loading then return inst.loading, LoadingCoords(165, 88) end
        local tex = inst.buttonArt
            or (inst.ej and inst.ej.button and inst.ej.button ~= 0 and inst.ej.button)
            or FindArt(inst, "UI-EJ-DUNGEONBUTTON-")
        if tex then return tex, unpack(BUTTON_COORDS) end
        return EJDIR .. "UI-EJ-LOREBG-Default", 0.05, 0.71, 0.18, 0.55
    end
    local function InstanceLoreArt(inst)
        -- New dungeons ship a pre-framed lore image (Art\Lore) built from their loading screen.
        if inst.loading and not inst.loreArt then return inst.loading, LoadingCoords(390, 330) end
        local tex = inst.loreArt
            or (inst.ej and inst.ej.lore and inst.ej.lore ~= 0 and inst.ej.lore)
            or FindArt(inst, "UI-EJ-LOREBG-")
            or (EJDIR .. "UI-EJ-LOREBG-Default")
        return tex, unpack(LORE_COORDS)
    end
    local function InstanceIconArt(inst)
        if inst.loading then return inst.loading, LoadingCoords(1, 1) end
        return InstanceButtonArt(inst)
    end
    local function InstanceBgArt(inst)
        if inst.bgArt then return inst.bgArt end
        if inst.ej and inst.ej.bg and inst.ej.bg ~= 0 then return inst.ej.bg end
        return FindArt(inst, "UI-EJ-BACKGROUND-") or (EJDIR .. "UI-EJ-BACKGROUND-Default")
    end
    -- Returns the boss portrait art, or nil when the boss has no Blizzard art
    local function BossIconArt(boss)
        -- A portrait chosen in the data wins, then DungeonSmart's own portraits
        -- (matched to the Forever models), then the client's own journal art.
        if boss.icon then return boss.icon end
        local npc = boss.npc or db.npc[boss.name]
        local own = npc and EJ.portraits and EJ.portraits[npc]
        if own then return own end
        if boss.ej and boss.ej.icon and boss.ej.icon ~= 0 then return boss.ej.icon end
        return nil
    end
    local function BossNPC(boss)
        return db.npc[boss.name] or boss.npc
    end
    local function BossDisplay(boss)
        return (boss.ej and boss.ej.display) or boss.display or db.display[boss.name]
    end
    local function BossHasModel(boss)
        return BossDisplay(boss) or BossNPC(boss)
    end

    -- The creatures of a multi-creature encounter, retail style: the list in
    -- Data/Dungeons.lua, with the client's own journal busts where it has them.
    -- Returns nil for a single-creature encounter.
    local function BossCreatures(boss)
        if not boss then return nil end
        if boss.creatureList ~= nil then return boss.creatureList or nil end
        local fromClient, byDisplay = {}, {}
        local ejc = boss.ej and boss.ej.creatures
        if ejc then
            for _, c in ipairs(ejc) do
                if c.name then fromClient[Normalize(c.name)] = c end
                if c.display then byDisplay[c.display] = c end
            end
        end
        local list = {}
        if boss.creatures then
            for _, c in ipairs(boss.creatures) do
                local name, npc, display = c[1] or c.name, c[2] or c.npc, c[3] or c.display
                local client = fromClient[Normalize(name)] or (display and byDisplay[display])
                if NAME_L then name = NX(name) elseif not ENGLISH and client and client.name and client.name ~= "" then name = client.name end
                list[#list + 1] = {
                    name = name, npc = npc,
                    display = display or (client and client.display),
                    icon = (npc and EJ.portraits and EJ.portraits[npc]) or (client and client.icon ~= 0 and client.icon) or nil,
                }
            end
        elseif ejc and #ejc > 1 then
            for _, c in ipairs(ejc) do
                list[#list + 1] = { name = c.name, display = c.display, icon = (c.icon ~= 0) and c.icon or nil }
            end
        end
        if #list == 0 and BossHasModel(boss) then
            -- A single boss still gets its one portrait, as on Retail.
            list[1] = { name = BName(boss), npc = BossNPC(boss), display = BossDisplay(boss), icon = BossIconArt(boss) }
        end
        if #list == 0 then list = false end
        boss.creatureList = list
        return list or nil
    end


    ---------------------------------------------------------------------------
    -- State
    ---------------------------------------------------------------------------
    local state = {
        kind = "dungeon",   -- bottom tab
        filter = "all",     -- instance grid filter
        search = "",
        instance = nil,
        boss = nil,
        infoTab = 1,        -- 1 overview, 2 loot, 3 abilities, 4 model
    }

    ---------------------------------------------------------------------------
    -- Main frame
    ---------------------------------------------------------------------------
    local f = CreateFrame("Frame", "DungeonSmartFrame", UIParent, "PortraitFrameTemplate")
    f:SetSize(800, 496)
    f:SetPoint("CENTER")
    f:SetToplevel(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:SetClampedToScreen(true)
    f:SetFrameStrata("MEDIUM")
    f:Hide()
    local function ApplyEscClose()
        for i = #UISpecialFrames, 1, -1 do
            if UISpecialFrames[i] == "DungeonSmartFrame" then tremove(UISpecialFrames, i) end
        end
        if opt.escClose then tinsert(UISpecialFrames, "DungeonSmartFrame") end
    end
    ApplyEscClose()
    f:SetScale(opt.scale or 1)
    EJ.frame = f

    if f.SetTitle then f:SetTitle(L.TITLE) end
    if f.SetPortraitToAsset then
        f:SetPortraitToAsset("Interface\\EncounterJournal\\UI-EJ-PortraitIcon")
    end

    -- Drag by the title bar
    local drag = CreateFrame("Frame", nil, f)
    drag:SetPoint("TOPLEFT", 60, 0)
    drag:SetPoint("TOPRIGHT", -28, 0)
    drag:SetHeight(22)
    drag:EnableMouse(true)
    drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", function() if not opt.lock then f:StartMoving() end end)
    drag:SetScript("OnDragStop", function()
        f:StopMovingOrSizing()
        local point, _, relPoint, x, y = f:GetPoint(1)
        db.pos = { point, relPoint, x, y }
    end)
    if db.pos then
        f:ClearAllPoints()
        f:SetPoint(db.pos[1], UIParent, db.pos[2], db.pos[3], db.pos[4])
    end

    f:HookScript("OnShow", function() PlaySnd("IG_SPELLBOOK_OPEN") end)
    f:HookScript("OnHide", function()
        PlaySnd("IG_SPELLBOOK_CLOSE")
        db.last = state.instance and { key = state.instance.key, boss = state.boss and state.boss.index } or nil
    end)

    -- Inset
    local inset = CreateFrame("Frame", nil, f, "InsetFrameTemplate")
    inset:SetPoint("TOPLEFT", 4, -60)
    inset:SetPoint("BOTTOMRIGHT", -4, 5)
    f.inset = inset

    ---------------------------------------------------------------------------
    -- Navigation bar (Home > Instance > Boss)
    ---------------------------------------------------------------------------
    local navBar
    local okNav = pcall(function()
        navBar = CreateFrame("Frame", "DungeonSmartFrameNavBar", f, "NavBarTemplate")
        navBar:SetSize(500, 34)
        navBar:SetPoint("TOPLEFT", 61, -22)
    end)
    if not okNav then navBar = nil end

    local J = {}   -- forward declared methods
    J.BossCreatures = BossCreatures

    ---------------------------------------------------------------------------
    -- Search box
    ---------------------------------------------------------------------------
    local search = CreateFrame("EditBox", "DungeonSmartFrameSearchBox", f, "SearchBoxTemplate")
    search:SetSize(210, 20)
    search:SetPoint("TOPRIGHT", -10, -32)
    search:HookScript("OnTextChanged", function(self)
        local text = self:GetText() or ""
        state.search = text:lower()
        if state.search ~= "" and state.instance then
            J.ShowHome()
        else
            J.RefreshGrid()
        end
    end)

    ---------------------------------------------------------------------------
    -- Instance select (grid of dungeon buttons)
    ---------------------------------------------------------------------------
    local grid = CreateFrame("Frame", nil, f)
    grid:SetPoint("TOPLEFT", inset, "TOPLEFT", 0, -2)
    grid:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -3, 0)
    f.instanceSelect = grid

    grid.bg = grid:CreateTexture(nil, "BACKGROUND")
    grid.bg:SetPoint("TOPLEFT", 3, -1)
    if AtlasExists("UI-EJ-Classic") then
        grid.bg:SetAtlas("UI-EJ-Classic", true)
    else
        grid.bg:SetTexture(EJDIR .. "UI-EJ-Cataclysm")
        grid.bg:SetSize(785, 425)
    end

    -- Legacy achievements that ask you to complete a set of dungeons. Each has
    -- a Horde and an Alliance copy on Wowhead with the same dungeons; the first
    -- id is used for the name, the client's own spelling when it has one.
    local SPELUNKER = {
        { key = "novice", ids = { 62031, 64016 }, label = "SPELUNKER_NOVICE", dungeons = {
            "RagefireChasm", "HallofThanes", "WailingCaverns", "ShadowfangKeep", "RuinsofLordaeron",
            "Deadmines", "ExcavationSite" } },
        { key = "experienced", ids = { 62032, 64017 }, label = "SPELUNKER_EXPERIENCED", dungeons = {
            "CityofDalaran", "Gnomeregan", "ScarletMonasteryGraveyard", "ScarletMonasteryArmory",
            "RazorfenKraul", "BlackfathomDeeps", "TheDrownedCity", "ScarletMonasteryLibrary",
            "ScarletMonasteryCathedral", "KroldokStronghold" } },
        { key = "master", ids = { 62033, 64018 }, label = "SPELUNKER_MASTER", dungeons = {
            "RazorfenDowns", "ZulFarrak", "AlcazPrison", "BlackrockDepths", "LowerBlackrockSpire",
            "Scholomance", "StratholmeServiceEntrance", "DireMaulNorth", "ShapersTerrace", "Uldaman",
            "Maraudon", "SunkenTemple", "BlackmawHold", "UpperBlackrockSpire", "StratholmeMainGate",
            "DireMaulEast", "DireMaulWest" } },
    }
    local SPELUNKER_BY_KEY = {}
    for _, a in ipairs(SPELUNKER) do
        a.set = {}
        for _, k in ipairs(a.dungeons) do a.set[k] = true end
        SPELUNKER_BY_KEY[a.key] = a
    end
    EJ.spelunker = SPELUNKER
    local function AchievementLabel(a)
        if GetAchievementInfo then
            for _, id in ipairs(a.ids) do
                local ok, _, name = pcall(GetAchievementInfo, id)
                if ok and type(name) == "string" and name ~= "" then return name end
            end
        end
        return L[a.label]
    end

    -- Filter dropdown, where retail puts the expansion dropdown
    pcall(function()
        local dd = CreateFrame("DropdownButton", nil, grid, "WowStyle1DropdownTemplate")
        dd:SetPoint("TOPRIGHT", grid, "TOPRIGHT", -24, -10)
        dd:SetWidth(160)
        local function IsSelected(v) return state.filter == v end
        local function SetSelected(v) state.filter = v; J.RefreshGrid() end
        dd:SetupMenu(function(_, root)
            root:CreateRadio(L.ALL, IsSelected, SetSelected, "all")
            root:CreateRadio(L.CLASSIC, IsSelected, SetSelected, "classic")
            root:CreateRadio(L.NEW, IsSelected, SetSelected, "new")
            -- The Legacy dungeon achievements (dungeons only)
            if state.kind ~= "raid" then
                if root.CreateDivider then root:CreateDivider() end
                for _, a in ipairs(SPELUNKER) do
                    root:CreateRadio(AchievementLabel(a), IsSelected, SetSelected, a.key)
                end
            end
        end)
        grid.dropdown = dd
    end)

    local gridScroll = CreateFrame("ScrollFrame", nil, grid)
    gridScroll:SetSize(748, 367)
    gridScroll:SetPoint("TOPLEFT", 14, -50)
    local gridChild = CreateFrame("Frame", nil, gridScroll)
    gridChild:SetSize(748, 367)
    gridScroll:SetScrollChild(gridChild)

    local gridBar = CreateFrame("EventFrame", nil, grid, "MinimalScrollBar")
    gridBar:SetPoint("TOPLEFT", gridScroll, "TOPRIGHT", 12, -6)
    gridBar:SetPoint("BOTTOMLEFT", gridScroll, "BOTTOMRIGHT", 12, -4)
    ScrollUtil.InitScrollFrameWithScrollBar(gridScroll, gridBar)

    local instanceButtons = {}
    local function GetInstanceButton(i)
        local b = instanceButtons[i]
        if b then return b end
        b = CreateFrame("Button", nil, gridChild)
        b:SetSize(174, 96)
        b.bgImage = b:CreateTexture(nil, "BACKGROUND")
        b.bgImage:SetAllPoints()
        SetButtonTex(b, "DungeonUp", "DungeonDown", "DungeonHi")

        b.name = b:CreateFontString(nil, "OVERLAY", "QuestTitleFontBlackShadow")
        b.name:SetSize(150, 0)
        b.name:SetPoint("TOP", 0, -15)

        b.range = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        b.range:SetJustifyH("LEFT")
        b.range:SetPoint("BOTTOMLEFT", 9, 9)
        b.range:SetTextColor(1, 0.82, 0)
        b.range:SetShadowColor(0, 0, 0, 1)
        b.range:SetShadowOffset(1, -1)

        -- "New" marker for Forever-only dungeons
        local okNew = pcall(function()
            b.newLabel = CreateFrame("Frame", nil, b, "NewFeatureLabelNoAnimateTemplate")
            b.newLabel:SetPoint("TOPRIGHT", 4, 2)
            b.newLabel:SetScale(0.85)
        end)
        if not okNew then
            b.newLabel = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            b.newLabel:SetPoint("TOPRIGHT", -8, -6)
            b.newLabel:SetText(NEW or "New")
            b.newLabel:SetTextColor(0.1, 1, 0.1)
        end

        b:SetScript("OnClick", function(self)
            J.ShowInstance(self.inst)
            PlaySnd("IG_SPELLBOOK_OPEN")
        end)
        b:SetScript("OnEnter", function(self)
            local inst = self.inst
            GameTooltip:SetOwner(self, "ANCHOR_LEFT")
            GameTooltip:SetText(IName(inst), 1, 1, 1)
            if inst.minLevel then
                GameTooltip:AddLine(J.LevelText(inst), 1, 0.82, 0)
                if inst.players then GameTooltip:AddLine(string.format(L.PLAYERS, inst.players), 1, 0.82, 0) end
            end
            if inst.zone then GameTooltip:AddLine(inst.locZone or inst.zone, 0.8, 0.8, 0.8) end
            if inst.new then GameTooltip:AddLine(L.NEW_TAG, 0.1, 1, 0.1) end
            GameTooltip:Show()
        end)
        b:SetScript("OnLeave", GameTooltip_Hide)
        instanceButtons[i] = b
        return b
    end

    local function InstanceMatches(inst)
        if state.filter == "new" and not inst.new then return false end
        if state.filter == "classic" and inst.new then return false end
        local ach = SPELUNKER_BY_KEY[state.filter]
        if ach and not ach.set[inst.key] then return false end
        local s = state.search
        if s == "" then return true end
        if inst.name:lower():find(s, 1, true) or IName(inst):lower():find(s, 1, true) then return true end
        if inst.zone and (inst.zone:lower():find(s, 1, true) or (inst.locZone and inst.locZone:lower():find(s, 1, true))) then return true end
        for _, boss in ipairs(inst.bosses) do
            if boss.name:lower():find(s, 1, true) or BName(boss):lower():find(s, 1, true) then return true end
            if boss.loot then
                for _, item in ipairs(boss.loot) do
                    if item[1] and item[1]:lower():find(s, 1, true) then return true end
                end
            end
        end
        return false
    end

    -- "Level 60" for a single level, "Levels 30-38" for a range.
    function J.LevelText(inst)
        local hi = inst.maxLevel or inst.minLevel
        if hi == inst.minLevel then return string.format(L.LEVEL, hi) end
        return string.format(L.LEVELS, inst.minLevel, hi)
    end

    -- Dungeons in the order chosen in Options: by level range (the order they
    -- were registered in) or alphabetically, ignoring a leading "The".
    local function SortKey(name)
        return (name or ""):gsub("^The ", ""):lower()
    end
    function J.SortedInstances(kind)
        local list = EJ.lists[kind] or {}
        if opt.sortBy ~= "name" then return list end
        local sorted = {}
        for i, inst in ipairs(list) do sorted[i] = inst end
        table.sort(sorted, function(a, b) return SortKey(IName(a)) < SortKey(IName(b)) end)
        return sorted
    end

    EJ.SortedInstances = J.SortedInstances

    function J.RefreshGrid()
        local list = J.SortedInstances(state.kind)
        local shown = 0
        local TOP, SPACING, W, H = 5, 15, 174, 96
        for _, inst in ipairs(list) do
            if InstanceMatches(inst) then
                shown = shown + 1
                local b = GetInstanceButton(shown)
                b.inst = inst
                b.name:SetText(IName(inst))
                local tex, l, r, t, bt = InstanceButtonArt(inst)
                b.bgImage:SetTexture(tex)
                b.bgImage:SetTexCoord(l, r, t, bt)
                -- Blizzard's button pictures leave a ~4px clear margin inside
                -- the frame; loading-screen art is inset to match.
                b.bgImage:ClearAllPoints()
                if inst.loading and not inst.buttonArt then
                    b.bgImage:SetPoint("TOPLEFT", 4, -4)
                    b.bgImage:SetPoint("BOTTOMRIGHT", -5, 4)
                else
                    b.bgImage:SetAllPoints()
                end
                local hi = inst.maxLevel or inst.minLevel
                b.range:SetText(inst.minLevel and (hi == inst.minLevel and tostring(hi) or string.format("%d-%d", inst.minLevel, hi)) or "")
                b.newLabel:SetShown((inst.new and opt.newHighlight) and true or false)
                local col = (shown - 1) % 4
                local row = math.floor((shown - 1) / 4)
                b:ClearAllPoints()
                b:SetPoint("TOPLEFT", col * (W + SPACING), -(TOP + row * (H + SPACING)))
                b:Show()
            end
        end
        for i = shown + 1, #instanceButtons do instanceButtons[i]:Hide() end
        local rows = math.ceil(shown / 4)
        gridChild:SetHeight(math.max(367, TOP + rows * (H + SPACING)))
        gridScroll:UpdateScrollChildRect()
    end

    ---------------------------------------------------------------------------
    -- Encounter frame
    ---------------------------------------------------------------------------
    local enc = CreateFrame("Frame", nil, f)
    enc:SetPoint("TOPLEFT", inset, "TOPLEFT", 0, 0)
    enc:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -3, 0)
    enc:Hide()
    f.encounter = enc

    local info = CreateFrame("Frame", nil, enc)
    info:SetSize(785, 425)
    info:SetPoint("BOTTOMRIGHT", -1, 2)
    enc.info = info

    info.bg = info:CreateTexture(nil, "BACKGROUND")
    info.bg:SetTexture(EJDIR .. "UI-EJ-JournalBG")
    info.bg:SetTexCoord(0, 0.766601562, 0, 0.830078125)
    info.bg:SetSize(785, 425)
    info.bg:SetPoint("BOTTOMRIGHT")

    info.leftShadow = NewTex(info, "BACKGROUND", "LeftPageHeader", 3)
    info.leftShadow:SetPoint("TOPLEFT", 0, -11)
    info.rightShadow = NewTex(info, "BACKGROUND", "RightPageHeader", 3)
    info.rightShadow:SetPoint("TOPRIGHT", 0, -11)
    info.rightShadow:Hide()

    info.instanceTitle = info:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    info.instanceTitle:SetSize(290, 12)
    info.instanceTitle:SetJustifyH("LEFT")
    info.instanceTitle:SetPoint("TOPLEFT", 65, -20)
    info.instanceTitle:SetTextColor(unpack(TITLE))

    info.encounterTitle = info:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    info.encounterTitle:SetSize(220, 12)
    info.encounterTitle:SetJustifyH("LEFT")
    info.encounterTitle:SetPoint("BOTTOMLEFT", info, "TOPRIGHT", -350, -36)
    info.encounterTitle:SetTextColor(unpack(TITLE))

    -- Round instance button (top left), returns to the instance page
    local instBtn = CreateFrame("Button", nil, info)
    instBtn:SetSize(64, 61)
    instBtn:SetPoint("TOPLEFT", 0, -3)
    instBtn.icon = instBtn:CreateTexture(nil, "BACKGROUND", nil, 6)
    instBtn.icon:SetSize(40, 40)
    instBtn.icon:SetPoint("CENTER")
    -- Circular mask as a separate MaskTexture: unlike Texture:SetMask, this still allows SetTexCoord
    instBtn.iconMask = instBtn:CreateMaskTexture()
    instBtn.iconMask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    instBtn.iconMask:SetAllPoints(instBtn.icon)
    instBtn.icon:AddMaskTexture(instBtn.iconMask)
    SetButtonTex(instBtn, "BossModelBtn", nil, "BossModelBtn")
    instBtn:SetScript("OnClick", function()
        if state.instance then J.ShowInstance(state.instance) end
        PlaySnd("IG_MAINMENU_OPTION_CHECKBOX_ON")
    end)
    info.instanceButton = instBtn

    ---------------------------------------------------------------------------
    -- Side tabs (Overview / Loot / Abilities / Model)
    ---------------------------------------------------------------------------
    local TAB_DEFS = {
        { key = "overview",  label = L.OVERVIEW,  sel = "TabBossSel",  unsel = "TabBossUnsel" },
        { key = "loot",      label = L.LOOT,      sel = "TabLootSel",  unsel = "TabLootUnsel" },
        { key = "abilities", label = L.ABILITIES, sel = "TabAbilSel",  unsel = "TabAbilUnsel" },
        { key = "model",     label = L.MODEL,     sel = "TabModelSel", unsel = "TabModelUnsel" },
    }
    info.tabs = {}
    for i, def in ipairs(TAB_DEFS) do
        local tab = CreateFrame("Button", nil, info)
        tab:SetID(i)
        tab:SetSize(63, 57)
        tab:SetMotionScriptsWhileDisabled(true)
        SetButtonTex(tab, "TabUnsel", "TabSel", "TabHi", "TabUnsel")
        tab.unselected = NewTex(tab, "OVERLAY", def.unsel)
        tab.unselected:SetPoint("RIGHT", -6, 0)
        tab.selected = NewTex(tab, "OVERLAY", def.sel)
        tab.selected:SetPoint("CENTER", tab.unselected, "CENTER")
        tab.selected:Hide()
        tab.tooltip = def.label
        if i == 1 then
            tab:SetPoint("TOPLEFT", info, "TOPRIGHT", -12, -35)
        else
            tab:SetPoint("TOP", info.tabs[i - 1], "BOTTOM", 0, 2)
        end
        tab:SetFrameLevel(info:GetFrameLevel() + 20)
        tab:SetScript("OnClick", function(self)
            J.SetInfoTab(self:GetID())
            PlaySnd("IG_ABILITY_PAGE_TURN")
        end)
        tab:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_CURSOR_RIGHT")
            GameTooltip:SetText(self.tooltip, nil, nil, nil, nil, true)
            if self:GetID() == 4 and not self:IsEnabled() and state.boss then
                GameTooltip:AddLine(L.MODEL_HINT, 1, 1, 1, true)
                GameTooltip:Show()
            end
        end)
        tab:SetScript("OnLeave", GameTooltip_Hide)
        info.tabs[i] = tab
    end

    local function SetTabEnabled(tab, enabled)
        tab:SetEnabled(enabled)
        local dt = tab:GetDisabledTexture()
        if dt then dt:SetDesaturated(not enabled) end
        tab.unselected:SetDesaturated(not enabled)
    end

    ---------------------------------------------------------------------------
    -- Scroll helper (ScrollFrame + MinimalScrollBar, retail style)
    ---------------------------------------------------------------------------
    local function MakeScroll(parent, width, height, barX, barTop, barBottom)
        local sf = CreateFrame("ScrollFrame", nil, parent)
        sf:SetSize(width, height)
        local child = CreateFrame("Frame", nil, sf)
        child:SetSize(width - 30, height)
        sf:SetScrollChild(child)
        local bar = CreateFrame("EventFrame", nil, parent, "MinimalScrollBar")
        bar:SetPoint("TOPLEFT", sf, "TOPRIGHT", barX or 5, barTop or -5)
        bar:SetPoint("BOTTOMLEFT", sf, "BOTTOMRIGHT", barX or 5, barBottom or 5)
        ScrollUtil.InitScrollFrameWithScrollBar(sf, bar)
        sf.child, sf.bar = child, bar
        -- keep=true preserves the current scroll position (clamped to the new
        -- range) so refreshes don't throw the list back to the top.
        sf.SetContentHeight = function(self, h, keep)
            local prev = keep and self:GetVerticalScroll() or 0
            child:SetHeight(math.max(h, 1))
            self:UpdateScrollChildRect()
            self:SetVerticalScroll(math.max(0, math.min(prev, h - self:GetHeight())))
            bar:SetShown(h > self:GetHeight() + 1)
        end
        sf:HookScript("OnShow", function(self) bar:SetShown(child:GetHeight() > self:GetHeight() + 1) end)
        sf:HookScript("OnHide", function() bar:Hide() end)
        return sf
    end

    ---------------------------------------------------------------------------
    -- Boss list (left page)
    ---------------------------------------------------------------------------
    -- First boss sits low enough that its art (13px above the button) clears
    -- the round instance icon beside the title.
    local BOSS_TOP = 38
    local bossScroll = MakeScroll(info, 338, 382, 5, -5, 5)
    bossScroll:SetPoint("BOTTOMLEFT", 25, 1)
    instBtn:SetFrameLevel(bossScroll:GetFrameLevel() + 10)
    bossScroll.child:SetWidth(325)

    local bossButtons = {}
    local function GetBossButton(i)
        local b = bossButtons[i]
        if b then return b end
        b = CreateFrame("Button", nil, bossScroll.child)
        b:SetSize(325, 55)
        SetButtonTex(b, "BossBtnUp", "BossBtnDown", "BossBtnHi")

        local holder = CreateFrame("Frame", nil, b)
        holder:SetSize(1, 1)
        holder:SetPoint("TOPLEFT", -4, 13)
        b.creature = holder:CreateTexture(nil, "OVERLAY", nil, 6)
        b.creature:SetSize(128, 64)
        b.creature:SetPoint("TOPLEFT")

        -- Still portrait of the creature (rendered by the game from its display ID),
        -- used when Blizzard has no journal portrait art for the boss
        b.portrait = holder:CreateTexture(nil, "OVERLAY", nil, 5)
        b.portrait:SetSize(42, 42)
        b.portrait:SetPoint("CENTER", b, "TOPLEFT", 38, -27)
        b.portraitMask = holder:CreateMaskTexture()
        b.portraitMask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        b.portraitMask:SetAllPoints(b.portrait)
        b.portrait:AddMaskTexture(b.portraitMask)
        -- Same round frame the journal uses around the dungeon icon (64x61 around a 40px image)
        b.portraitRing = NewTex(holder, "OVERLAY", "BossModelBtn", 7)
        b.portraitRing:SetSize(64, 61)
        b.portraitRing:SetPoint("CENTER", b.portrait, "CENTER")
        b.portrait:Hide(); b.portraitRing:Hide()

        b:SetNormalFontObject("GameFontNormalMed3")
        b:SetHighlightFontObject("GameFontNormalMed3")
        b:SetDisabledFontObject("GameFontHighlightMedium")
        b:SetText(" ")
        local fs = b:GetFontString()
        fs:ClearAllPoints()
        fs:SetPoint("LEFT", 105, -3)
        fs:SetSize(160, 40)
        fs:SetJustifyH("LEFT")
        fs:SetJustifyV("MIDDLE")
        b.text = fs

        b:SetScript("OnClick", function(self)
            J.ShowBoss(self.boss)
            PlaySnd("IG_SPELLBOOK_OPEN")
        end)
        bossButtons[i] = b
        return b
    end

    local function RefreshBossList(keep)
        local inst = state.instance
        local n = 0
        if inst then
            for i, boss in ipairs(inst.bosses) do
                n = i
                local b = GetBossButton(i)
                b.boss = boss
                b:SetText(BName(boss))
                b.text:SetTextColor(unpack(BOSSTXT))
                local art = BossIconArt(boss)
                local display = BossDisplay(boss)
                if not art and display and SetPortraitTextureFromCreatureDisplayID then
                    b.creature:Hide()
                    SetPortraitTextureFromCreatureDisplayID(b.portrait, display)
                    b.portrait:Show(); b.portraitRing:Show()
                else
                    b.creature:SetTexture(art or (EJDIR .. "UI-EJ-BOSS-Default"))
                    -- Some portraits sit a little off-centre in their art; nudge them left
                    b.creature:ClearAllPoints()
                    b.creature:SetPoint("TOPLEFT", -(boss.iconX or 0), 0)
                    b.creature:Show()
                    b.portrait:Hide(); b.portraitRing:Hide()
                end
                b:ClearAllPoints()
                b:SetPoint("TOPLEFT", 0, -(BOSS_TOP + (i - 1) * 70))
                if state.boss == boss then b:LockHighlight() else b:UnlockHighlight() end
                b:Show()
            end
        end
        for i = n + 1, #bossButtons do bossButtons[i]:Hide() end
        bossScroll:SetContentHeight(BOSS_TOP + n * 70, keep)

        if not bossScroll.empty then
            bossScroll.empty = bossScroll.child:CreateFontString(nil, "ARTWORK", "GameFontBlack")
            bossScroll.empty:SetPoint("TOPLEFT", 10, -20)
            bossScroll.empty:SetWidth(300)
            bossScroll.empty:SetJustifyH("LEFT")
            bossScroll.empty:SetTextColor(unpack(BROWN))
        end
        bossScroll.empty:SetText(L.NO_BOSSES)
        bossScroll.empty:SetShown(n == 0)
    end

    ---------------------------------------------------------------------------
    -- Instance page (right page when no boss is selected)
    ---------------------------------------------------------------------------
    local instPage = CreateFrame("Frame", nil, enc)
    instPage:SetSize(390, 425)
    instPage:SetPoint("BOTTOMRIGHT", -1, 2)
    instPage:SetFrameLevel(info:GetFrameLevel() + 5)
    enc.instance = instPage

    instPage.loreBG = instPage:CreateTexture(nil, "BACKGROUND")
    instPage.loreBG:SetSize(390, 330)
    instPage.loreBG:SetPoint("TOP", 3, -9)
    instPage.loreBG:SetTexCoord(0, 0.7617187, 0, 0.65625)

    instPage.titleBG = NewTex(instPage, "ARTWORK", "DungeonNameBg")
    instPage.titleBG:SetPoint("TOP", instPage.loreBG, "TOP", 0, -38)

    instPage.title = instPage:CreateFontString(nil, "OVERLAY", "QuestFont_Super_Huge")
    instPage.title:SetSize(320, 35)
    instPage.title:SetJustifyH("CENTER")
    instPage.title:SetJustifyV("BOTTOM")
    instPage.title:SetPoint("TOP", 0, -48)

    -- Two map buttons on the dungeon page, in Blizzard's quest-map style:
    -- "Show Map" (the dungeon map) and, above it, "Show Map Pin" (a waypoint
    -- on the world map at the entrance).
    local function MakeMapButton(label, bottom)
        local btn = CreateFrame("Button", nil, instPage)
        btn:SetSize(48, 32)
        btn:SetPoint("BOTTOMLEFT", 33, bottom)
        local shadow = NewTex(btn, "BACKGROUND", "ShowMapBG")
        shadow:SetPoint("LEFT", -3, 5)
        btn.texture = btn:CreateTexture(nil, "ARTWORK")
        btn.texture:SetTexture("Interface\\QuestFrame\\UI-QuestMap_Button")
        btn.texture:SetSize(48, 32)
        btn.texture:SetPoint("RIGHT")
        btn.texture:SetTexCoord(0.125, 0.875, 0.0, 0.5)
        btn.text = btn:CreateFontString(nil, "ARTWORK", "GameFontNormal")
        btn.text:SetPoint("LEFT", btn, "RIGHT", 2, 0)
        btn.text:SetText(label)
        local hi = btn:CreateTexture(nil, "HIGHLIGHT")
        hi:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
        hi:SetBlendMode("ADD")
        hi:SetSize(36, 25)
        hi:SetPoint("RIGHT", -7, 0)
        btn:SetScript("OnMouseDown", function(self) self.texture:SetTexCoord(0.125, 0.875, 0.5, 1.0) end)
        btn:SetScript("OnMouseUp", function(self) self.texture:SetTexCoord(0.125, 0.875, 0.0, 0.5) end)
        return btn
    end

    local mapBtn = MakeMapButton(L.SHOW_DUNGEON_MAP, 126)
    mapBtn:SetScript("OnClick", function()
        if state.instance then J.ShowMap(state.instance) end
    end)

    local pinBtn = MakeMapButton(L.SHOW_MAP, 162)
    pinBtn:SetScript("OnClick", function()
        local inst = state.instance
        if not inst or not inst.map then return end
        if inst.x and inst.y and C_Map and C_Map.SetUserWaypoint and UiMapPoint and C_Map.CanSetUserWaypointOnMap
            and C_Map.CanSetUserWaypointOnMap(inst.map) then
            pcall(function()
                C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(inst.map, inst.x / 100, inst.y / 100))
                if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                    C_SuperTrack.SetSuperTrackedUserWaypoint(true)
                end
            end)
        end
        if OpenWorldMap then
            pcall(OpenWorldMap, inst.map)
        elseif ToggleWorldMap then
            ToggleWorldMap()
        end
    end)
    instPage.mapButton = mapBtn
    instPage.pinButton = pinBtn

    -- Map levels this client can draw: bundled pictures always, and levels
    -- that use the game's own map art only when the client has that art.
    local clientArt = {}
    local function ClientMapArt(uiMap)
        if clientArt[uiMap] ~= nil then return clientArt[uiMap] or nil end
        local art = false
        if uiMap and C_Map and C_Map.GetMapArtLayers and C_Map.GetMapArtLayerTextures then
            local okL, layers = pcall(C_Map.GetMapArtLayers, uiMap)
            local okT, textures = pcall(C_Map.GetMapArtLayerTextures, uiMap, 1)
            if okL and type(layers) == "table" and layers[1] and okT and type(textures) == "table" and #textures > 0 then
                art = { layer = layers[1], textures = textures }
            end
        end
        clientArt[uiMap] = art
        return art or nil
    end
    J.ClientMapArt = ClientMapArt
    local usable = {}
    function J.MapFloors(inst)
        local data = inst and EJ.maps and EJ.maps[inst.key]
        if not data then return nil end
        if usable[inst.key] then return usable[inst.key] end
        local list = {}
        for _, fl in ipairs(data.floors) do
            if fl.file or ClientMapArt(fl.uiMap) then list[#list + 1] = fl end
        end
        usable[inst.key] = list
        return list
    end

    -- Show each map button only when it has something to show.
    function J.UpdateMapButton(inst)
        local floorsHere = inst and J.MapFloors(inst)
        mapBtn:SetShown(floorsHere and #floorsHere > 0 or false)
        pinBtn:SetShown(inst and inst.map ~= nil or false)
    end

    local loreScroll = MakeScroll(instPage, 315, 95, 9, -6, 6)
    loreScroll:SetPoint("BOTTOMLEFT", 35, 5)
    loreScroll.child:SetWidth(310)
    loreScroll.text = loreScroll.child:CreateFontString(nil, "ARTWORK", "GameFontBlack")
    loreScroll.text:SetPoint("TOPLEFT")
    loreScroll.text:SetWidth(305)
    loreScroll.text:SetJustifyH("LEFT")
    loreScroll.text:SetJustifyV("TOP")
    loreScroll.text:SetTextColor(0.13, 0.07, 0.01)
    instPage.lore = loreScroll

    ---------------------------------------------------------------------------
    -- Overview (boss description) page
    ---------------------------------------------------------------------------
    local overview = MakeScroll(info, 350, 383, -15, -6, 6)
    overview:SetPoint("BOTTOMRIGHT", -5, 1)
    overview.child:SetWidth(320)
    local ovc = overview.child
    ovc.lore = ovc:CreateFontString(nil, "ARTWORK", "GameFontBlack")
    ovc.lore:SetPoint("TOPLEFT", 2, -8)
    ovc.lore:SetWidth(315)
    ovc.lore:SetJustifyH("LEFT")
    ovc.lore:SetTextColor(unpack(BROWN))
    ovc.header = NewTex(ovc, "ARTWORK", "HeaderOverview")
    ovc.header:SetPoint("TOP", ovc.lore, "BOTTOM", 0, -6)
    ovc.header:SetPoint("LEFT", ovc, "LEFT", -3, 0)
    ovc.headerTitle = ovc:CreateFontString(nil, "ARTWORK", "GameFontNormal")
    ovc.headerTitle:SetPoint("BOTTOMLEFT", ovc.header, "BOTTOMLEFT", 8, 6)
    ovc.headerTitle:SetText(L.OVERVIEW)
    ovc.headerTitle:SetTextColor(0.929, 0.788, 0.620)
    ovc.bullets = {}
    ovc.summary = ovc:CreateFontString(nil, "ARTWORK", "GameFontBlack")
    ovc.summary:SetWidth(305)
    ovc.summary:SetJustifyH("LEFT")
    ovc.summary:SetTextColor(unpack(BROWN))

    local function GetBullet(i)
        local bl = ovc.bullets[i]
        if bl then return bl end
        bl = CreateFrame("Frame", nil, ovc)
        bl:SetSize(300, 15)
        bl.icon = NewTex(bl, "ARTWORK", "Bullet")
        bl.icon:SetPoint("TOPLEFT")
        bl.text = bl:CreateFontString(nil, "ARTWORK", "GameFontBlack")
        bl.text:SetPoint("TOPLEFT", bl.icon, "TOPRIGHT", 4, 0)
        bl.text:SetWidth(290)
        bl.text:SetJustifyH("LEFT")
        bl.text:SetTextColor(unpack(BROWN))
        ovc.bullets[i] = bl
        return bl
    end

    ---------------------------------------------------------------------------
    -- Abilities page
    ---------------------------------------------------------------------------
    local details = MakeScroll(info, 350, 383, -15, -6, 6)
    details:SetPoint("BOTTOMRIGHT", -5, 1)
    details.child:SetWidth(320)
    details.headers = {}
    info.details = details

    -- A boss's abilities: its own list, else the shared table in Data/Abilities.lua.
    -- Missing names, icons and descriptions are filled from the game client.
    local function SpellText(id)
        if not id then return nil end
        local desc = C_Spell and C_Spell.GetSpellDescription and C_Spell.GetSpellDescription(id)
        if (not desc or desc == "") and GetSpellDescription then desc = GetSpellDescription(id) end
        if desc and desc ~= "" then return desc end
        return nil
    end
    -- The Retail journal's own section tree for a boss (Data/Journal.lua), if any.
    local function BossJournal(boss)
        local byInst = EJ.journal and boss and boss.instance and EJ.journal[boss.instance.key]
        return byInst and byInst[boss.name]
    end
    J.BossJournal = BossJournal

    -- A boss's abilities: Blizzard's journal sections when there are some, else
    -- the Wowhead list in Data/Abilities.lua. Each row: kind (0 header/stage,
    -- 1 creature, 2 ability), name, desc, depth, flags, spell, icon, display.
    -- Missing names, icons and descriptions are filled from the game client.
    function J.BossAbilities(boss)
        if not boss then return nil end
        if boss.abilities then return boss.abilities end
        local list = {}
        local jr = BossJournal(boss)
        if jr and jr.sections then
            for _, r in ipairs(jr.sections) do
                list[#list + 1] = { kind = r[1], name = (r[1] == 1 and NX(r[2])) or TX(r[2]), desc = (r[3] ~= "" and TX(r[3])) or nil, depth = r[4] or 0,
                    flags = r[5] or 0, spell = r[6], icon = r[7], display = r[8], blizzard = true }
            end
        else
            local byInst = EJ.bossAbilities and boss.instance and EJ.bossAbilities[boss.instance.key]
            local rows = byInst and byInst[boss.name]
            if not rows then return nil end
            local displayOf = {}
            for _, c in ipairs(boss.creatures or {}) do displayOf[c[2] or c.npc or 0] = c[3] or c.display end
            for _, r in ipairs(rows) do
                local spell = (r[1] and r[1] ~= 0) and r[1] or nil
                local creature = spell == nil and r[6] ~= nil
                list[#list + 1] = { kind = creature and 1 or 2, spell = spell, name = creature and NX(r[2]) or r[2], icon = r[3], desc = r[4],
                    depth = r[5] or 0, npc = r[6], display = creature and displayOf[r[6]] or nil, flags = 0 }
            end
        end
        if #list == 0 then return nil end
        boss.abilities = list
        return list
    end

    -- Role and mechanic icons, the same set the Retail journal uses
    -- (Interface\EncounterJournal\UI-EJ-Icons: 8 columns x 2 rows of 32px).
    local FLAG_TEX = EJDIR .. "UI-EJ-Icons"
    local FLAG_TIPS = L.FLAGS
    local function SetFlagIcon(tex, index)
        local l = (index % 8) / 8
        local t = math.floor(index / 8) / 2
        tex:SetTexture(FLAG_TEX)
        tex:SetTexCoord(l, l + 0.125, t, t + 0.5)
    end
    local ROLE_FLAG = { tank = 0, dps = 1, healer = 2 }

    -- Collapsible section headers (Retail journal style), shared by the
    -- Overview and Abilities pages. Each scroll gets its own pool.
    local function OnHyperlinkEnter(self, link)
        GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
        local ok = pcall(GameTooltip.SetHyperlink, GameTooltip, link)
        if ok then GameTooltip:Show() else GameTooltip:Hide() end
    end
    local function EnableLinks(frame)
        if frame.SetHyperlinksEnabled then frame:SetHyperlinksEnabled(true) end
        frame:SetScript("OnHyperlinkEnter", OnHyperlinkEnter)
        frame:SetScript("OnHyperlinkLeave", GameTooltip_Hide)
    end

    local function MakeSectionPool(scroll, relayout)
        local pool = {}
        local child = scroll.child
        EnableLinks(child)
        local function Get(i)
            local h = pool[i]
            if h then return h end
            h = CreateFrame("Button", nil, child)
            h:SetSize(315, 24)
            h.l = NewTex(h, "BACKGROUND", "HdrUpL");  h.l:SetPoint("LEFT", -1, -1)
            h.r = NewTex(h, "BACKGROUND", "HdrUpR");  h.r:SetPoint("RIGHT", 3, -1)
            h.m = NewTex(h, "BACKGROUND", "HdrUpM", -2)
            h.m:SetPoint("LEFT", h.l, "RIGHT", -32, 0); h.m:SetPoint("RIGHT", h.r, "LEFT", 32, 0)
            local hl = NewTex(h, "HIGHLIGHT", "HdrHiL"); hl:SetPoint("LEFT", -1, -1)
            local hr = NewTex(h, "HIGHLIGHT", "HdrHiR"); hr:SetPoint("RIGHT", 3, -1)
            local hm = NewTex(h, "HIGHLIGHT", "HdrHiM")
            hm:SetPoint("LEFT", hl, "RIGHT", -32, 0); hm:SetPoint("RIGHT", hr, "LEFT", 32, 0)

            h.expandedIcon = h:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
            h.expandedIcon:SetSize(12, 12)
            h.expandedIcon:SetPoint("LEFT", 5, 0)
            h.abilityIcon = h:CreateTexture(nil, "OVERLAY")
            h.abilityIcon:SetSize(18, 18)
            h.abilityIcon:SetPoint("LEFT", h.expandedIcon, "RIGHT", 5, 0)
            -- Creature headers show a round portrait.
            h.portrait = h:CreateTexture(nil, "OVERLAY", nil, 1)
            h.portrait:SetSize(30, 30)
            h.portrait:SetPoint("LEFT", h.expandedIcon, "RIGHT", 3, 0)
            if h.CreateMaskTexture then
                local mask = h:CreateMaskTexture()
                mask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
                mask:SetAllPoints(h.portrait)
                h.portrait:AddMaskTexture(mask)
            end
            h.portraitRing = NewTex(h, "OVERLAY", "CreatureFrameSm", 2)
            h.portraitRing:SetSize(38, 38)
            h.portraitRing:SetPoint("CENTER", h.portrait, "CENTER", 0, 0)
            -- Up to four role / mechanic icons on the right.
            h.flagIcons = {}
            for f = 1, 4 do
                local fi = CreateFrame("Frame", nil, h)
                fi:SetSize(16, 16)
                fi:SetPoint("RIGHT", h, "RIGHT", -8 - (f - 1) * 17, 0)
                fi.tex = fi:CreateTexture(nil, "OVERLAY")
                fi.tex:SetAllPoints()
                fi:SetScript("OnEnter", function(self)
                    if not self.tip then return end
                    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                    GameTooltip:SetText(self.tip)
                    GameTooltip:Show()
                end)
                fi:SetScript("OnLeave", GameTooltip_Hide)
                h.flagIcons[f] = fi
            end
            h.title = h:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            h.title:SetJustifyH("LEFT")
            h.title:SetWordWrap(false)

            h.descBG = NewTex(child, "BACKGROUND", "AbilityTextBG")
            h.descBot = NewTex(child, "BACKGROUND", "AbilityTextBot")
            h.desc = child:CreateFontString(nil, "ARTWORK", "GameFontBlack")
            h.desc:SetWidth(300)
            h.desc:SetJustifyH("LEFT")
            h.desc:SetTextColor(unpack(BROWN))
            h.descBG:SetPoint("TOPLEFT", h.desc, "TOPLEFT", -9, 12)
            h.descBG:SetPoint("BOTTOMRIGHT", h.desc, "BOTTOMRIGHT", 9, -11)
            h.descBot:SetPoint("LEFT", h.descBG, "BOTTOMLEFT")
            h.descBot:SetPoint("RIGHT", h.descBG, "BOTTOMRIGHT")

            h:SetScript("OnEnter", function(self)
                if self.spell and GameTooltip.SetSpellByID then
                    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                    local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, self.spell)
                    if ok then GameTooltip:Show() else GameTooltip:Hide() end
                end
            end)
            h:SetScript("OnLeave", GameTooltip_Hide)
            h:SetScript("OnClick", function(self)
                local ab = self.ab
                if not ab then return end
                ab.expanded = not ab.expanded
                relayout(true)
                PlaySnd(ab.expanded and "IG_MAINMENU_OPTION_CHECKBOX_ON" or "IG_MAINMENU_OPTION_CHECKBOX_OFF")
            end)
            pool[i] = h
            return h
        end

        -- Lays the rows out from y (negative, downwards). Returns the new y and
        -- the number of headers shown.
        local function Layout(list, y)
            local n = 0
            local hideBelow
            for idx, ab in ipairs(list) do
                local depth = ab.depth or 0
                local nxt = list[idx + 1]
                local hasKids = nxt and (nxt.depth or 0) > depth
                if ab.expanded == nil then ab.expanded = (ab.kind == 0 or ab.kind == 1 or ab.kind == 3) end
                local skip = false
                if hideBelow and depth > hideBelow then
                    skip = true
                else
                    hideBelow = nil
                    -- A creature with nothing listed under it gets no header.
                    if ab.kind == 1 and not hasKids and not ab.desc then skip = true end
                end
                if not skip then
                    if not ab.expanded and hasKids then hideBelow = depth end
                    n = n + 1
                    local h = Get(n)
                    h.ab = ab
                    local indent = depth * 14
                    h:ClearAllPoints()
                    h:SetPoint("TOPLEFT", 2 + indent, y)
                    h:SetWidth(315 - indent)
                    h.spell = ab.spell
                    if ab.spell then
                        if not ENGLISH and not ab.localized then
                            ab.localized = true
                            local n = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(ab.spell)
                            if n and n ~= "" then ab.name = n end
                            local d = SpellText(ab.spell)
                            if d and ab.kind ~= 1 then ab.desc = d end
                        end
                        if (not ab.name or ab.name == "") and C_Spell and C_Spell.GetSpellName then ab.name = C_Spell.GetSpellName(ab.spell) end
                        if not ab.icon and C_Spell and C_Spell.GetSpellTexture then ab.icon = C_Spell.GetSpellTexture(ab.spell) end
                        if not ab.desc then ab.desc = SpellText(ab.spell) end
                    end
                    h.title:SetText(ab.name or "")
                    h.title:ClearAllPoints()
                    -- Flag icons
                    local nf = 0
                    local flags = ab.flags or 0
                    for bit = 0, 11 do
                        if nf < 4 and math.floor(flags / 2 ^ bit) % 2 == 1 then
                            nf = nf + 1
                            local fi = h.flagIcons[nf]
                            SetFlagIcon(fi.tex, bit)
                            fi.tip = FLAG_TIPS[bit + 1]
                            fi:Show()
                        end
                    end
                    for f = nf + 1, 4 do h.flagIcons[f]:Hide() end
                    h.title:SetPoint("RIGHT", -10 - nf * 17, -1)

                    local display = ab.kind == 1 and ab.display
                    h.abilityIcon:SetTexCoord(0, 1, 0, 1)
                    if display and SetPortraitTextureFromCreatureDisplayID then
                        SetPortraitTextureFromCreatureDisplayID(h.portrait, display)
                        h.portrait:Show(); h.portraitRing:Show(); h.abilityIcon:Hide()
                        h.title:SetPoint("LEFT", h.portrait, "RIGHT", 8, -1)
                    else
                        h.portrait:Hide(); h.portraitRing:Hide()
                        if ab.kind == 3 and ab.role then
                            SetFlagIcon(h.abilityIcon, ROLE_FLAG[ab.role] or 0)
                            h.abilityIcon:Show()
                            h.title:SetPoint("LEFT", h.abilityIcon, "RIGHT", 5, -1)
                        elseif ab.icon then
                            h.abilityIcon:SetTexture(type(ab.icon) == "number" and ab.icon or ("Interface\\Icons\\" .. ab.icon))
                            h.abilityIcon:Show()
                            h.title:SetPoint("LEFT", h.abilityIcon, "RIGHT", 5, -1)
                        else
                            h.abilityIcon:Hide()
                            h.title:SetPoint("LEFT", h.expandedIcon, "RIGHT", 5, -1)
                        end
                    end
                    local open = ab.expanded and true or false
                    h.expandedIcon:SetText(open and "-" or "+")
                    SetTex(h.l, open and "HdrExpL" or "HdrUpL")
                    SetTex(h.r, open and "HdrExpR" or "HdrUpR")
                    SetTex(h.m, open and "HdrExpM" or "HdrUpM")
                    h:Show()
                    y = y - (display and 30 or 24)
                    if open and ab.desc then
                        h.desc:ClearAllPoints()
                        h.desc:SetPoint("TOPLEFT", child, "TOPLEFT", 12 + indent, y - 14)
                        h.desc:SetWidth(300 - indent)
                        h.desc:SetText(ab.desc)
                        h.desc:Show(); h.descBG:Show(); h.descBot:Show()
                        y = y - (h.desc:GetStringHeight() + 30)
                    else
                        h.desc:Hide(); h.descBG:Hide(); h.descBot:Hide()
                    end
                    y = y - 6
                end
            end
            for i = n + 1, #pool do
                local h = pool[i]
                h:Hide(); h.desc:Hide(); h.descBG:Hide(); h.descBot:Hide()
            end
            return y, n
        end
        return Get, Layout, pool
    end

    local GetAbilityHeader, LayoutSections, abilityPool
    function J.LayoutAbilities(keep)
        local list = J.BossAbilities(state.boss) or {}
        local y, n = LayoutSections(list, -8)
        if not details.empty then
            details.empty = details.child:CreateFontString(nil, "ARTWORK", "GameFontBlack")
            details.empty:SetPoint("TOPLEFT", 8, -12)
            details.empty:SetTextColor(unpack(BROWN))
            details.empty:SetText(L.NO_ABILITIES)
        end
        details.empty:SetShown(n == 0)
        details:SetContentHeight(-y + 10, keep)
    end
    GetAbilityHeader, LayoutSections, abilityPool = MakeSectionPool(details, function(keep) J.LayoutAbilities(keep) end)
    details.headers = abilityPool

    -- Overview page: lore, then the Overview summary with Tanks / Healers /
    -- Damage Dealers tips, then the encounter's stages (Retail journal style).
    local ROLE_ORDER = { { "tank", L.TANKS }, { "healer", L.HEALERS }, { "dps", L.DAMAGE } }
    local LayoutOverviewSections
    function J.LayoutOverview(keep)
        local boss = state.boss
        if not boss then return end
        local jr = BossJournal(boss)
        local lines = {}
        if type(boss.overview) == "table" then
            for _, line in ipairs(boss.overview) do lines[#lines + 1] = TX(line) end
        elseif type(boss.overview) == "string" then
            lines[#lines + 1] = TX(boss.overview)
        end
        if boss.wing then lines[#lines + 1] = string.format(L.WING, boss.wing) end

        local summary = jr and TX(jr.overview)
        local showHeader = (#lines > 0) or summary ~= nil
        ovc.header:SetShown(showHeader)
        ovc.headerTitle:SetShown(showHeader)
        local y = 8 + ovc.lore:GetStringHeight() + 6
        if showHeader then y = y + 30 + 8 end
        if summary then
            ovc.summary:ClearAllPoints()
            ovc.summary:SetPoint("TOPLEFT", 8, -y)
            ovc.summary:SetText(summary)
            ovc.summary:Show()
            y = y + ovc.summary:GetStringHeight() + 10
        else
            ovc.summary:Hide()
        end
        for i, line in ipairs(lines) do
            local bl = GetBullet(i)
            bl:ClearAllPoints()
            bl:SetPoint("TOPLEFT", 13, -y)
            bl.text:SetText(line)
            bl:SetHeight(math.max(15, bl.text:GetStringHeight()))
            bl:Show()
            y = y + bl:GetHeight() + 6
        end
        for i = #lines + 1, #ovc.bullets do ovc.bullets[i]:Hide() end

        -- Role tips and stages, built once per boss so open/closed state sticks.
        if not boss.overviewSections then
            local list = {}
            if jr and jr.overviewTree then
                -- Multi-boss encounters: one section per boss, Retail style.
                for _, r in ipairs(jr.overviewTree) do
                    list[#list + 1] = { kind = r[1], name = (r[1] == 1 and NX(r[2])) or TX(r[2]), desc = (r[3] ~= "" and TX(r[3])) or nil, depth = r[4] or 0,
                        flags = r[5] or 0, spell = r[6], icon = r[7], expanded = false,
                        display = r[8] or (r[1] == 1 and r[2] == boss.name and BossDisplay(boss)) or nil }
                end
            elseif jr and jr.roles then
                for _, r in ipairs(ROLE_ORDER) do
                    local tips = jr.roles[r[1]]
                    if tips and #tips > 0 then
                        local t = {}
                        for k, tip in ipairs(tips) do t[k] = "\226\128\162 " .. TX(tip) end
                        list[#list + 1] = { kind = 3, role = r[1], name = r[2], desc = table.concat(t, "\n"), depth = 0 }
                    end
                end
            end
            if jr and jr.stages and not jr.overviewTree then
                for _, st in ipairs(jr.stages) do
                    list[#list + 1] = { kind = 0, name = TX(st[1]), desc = TX(st[2]), depth = st[3] or 0 }
                end
            end
            -- Sections start collapsed. A single boss heading that holds everything
            -- else stays open, so its strategy and section headings are visible.
            local top = 0
            for _, r in ipairs(list) do if (r.depth or 0) == 0 then top = top + 1 end end
            if top == 1 and list[1] and list[1].kind == 1 then list[1].expanded = true end
            for _, r in ipairs(list) do if r.expanded == nil then r.expanded = false end end
            boss.overviewSections = list
        end
        y = y + 4
        local ny = LayoutOverviewSections(boss.overviewSections, -y)
        overview:SetContentHeight(-ny + 10, keep)
    end
    local _
    _, LayoutOverviewSections = MakeSectionPool(overview, function(keep) J.LayoutOverview(keep) end)

    ---------------------------------------------------------------------------
    -- Loot page
    ---------------------------------------------------------------------------
    local lootContainer = CreateFrame("Frame", nil, info)
    lootContainer:SetSize(345, 382)
    lootContainer:SetPoint("BOTTOMRIGHT", -5, 1)
    lootContainer:SetFrameLevel(info:GetFrameLevel() + 6)
    local lootScroll = MakeScroll(lootContainer, 345, 350, 5, -5, 5)
    lootScroll:SetPoint("BOTTOMRIGHT", -20, 1)
    lootScroll.child:SetWidth(330)

    -- Retail-style filters above the list: class and slot.
    local LF = EJ.LootFilter
    local function LootClass()
        local c = opt.lootClass
        if c == "PLAYER" or c == nil then c = LF and LF.PlayerClass() or "ALL" end
        return c or "ALL"
    end
    local function ClassLabel(c)
        if c == "ALL" then return L.LOOT_ALL_CLASSES end
        local name = (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[c]) or c
        local col = RAID_CLASS_COLORS and RAID_CLASS_COLORS[c]
        if col and col.WrapTextInColorCode then return col:WrapTextInColorCode(name) end
        return name
    end
    local function SlotLabel(sl)
        if sl == "ALL" then return L.LOOT_ALL_SLOTS end
        if sl == "OTHER" then return L.LOOT_OTHER end
        local key = LF and LF.SLOT_LABEL[sl]
        return (key and _G[key]) or sl
    end
    if LF then pcall(function()
        local cdd = CreateFrame("DropdownButton", nil, lootContainer, "WowStyle1DropdownTemplate")
        cdd:SetPoint("TOPLEFT", 8, -4)
        cdd:SetWidth(150)
        cdd:SetupMenu(function(_, root)
            local function IsSel(v) return LootClass() == v end
            local function Set(v)
                opt.lootClass = (v == (LF.PlayerClass())) and "PLAYER" or v
                J.RefreshLoot()
            end
            root:CreateRadio(L.LOOT_ALL_CLASSES, IsSel, Set, "ALL")
            if root.CreateDivider then root:CreateDivider() end
            for _, c in ipairs(LF.CLASSES) do root:CreateRadio(ClassLabel(c), IsSel, Set, c) end
        end)
        if cdd.SetSelectionTranslator then
            cdd:SetSelectionTranslator(function() return ClassLabel(LootClass()) end)
        end
        local sdd = CreateFrame("DropdownButton", nil, lootContainer, "WowStyle1DropdownTemplate")
        sdd:SetPoint("TOPRIGHT", -22, -4)
        sdd:SetWidth(140)
        sdd:SetupMenu(function(_, root)
            local function IsSel(v) return (opt.lootSlot or "ALL") == v end
            local function Set(v) opt.lootSlot = v; J.RefreshLoot() end
            root:CreateRadio(L.LOOT_ALL_SLOTS, IsSel, Set, "ALL")
            if root.CreateDivider then root:CreateDivider() end
            for _, sl in ipairs(LF.SLOTS) do root:CreateRadio(SlotLabel(sl), IsSel, Set, sl) end
        end)
        lootContainer.classFilter, lootContainer.slotFilter = cdd, sdd
    end) end
    local lootEmpty = lootContainer:CreateFontString(nil, "OVERLAY", "GameFontBlack")
    lootEmpty:SetPoint("TOP", lootScroll, "TOP", 0, -30)
    lootEmpty:SetWidth(280)
    lootEmpty:SetTextColor(unpack(BROWN))
    lootEmpty:SetText(L.LOOT_NONE)
    lootEmpty:Hide()
    local function LootPasses(e)
        if not LF then return true end
        local id = e[6]
        return LF.ForClass(id, LootClass(), e[1]) and LF.ForSlot(id, opt.lootSlot or "ALL")
    end

    local lootRows = {}
    local pendingItems = {}

    local function ResolveItem(entry)
        local r = {
            name = entry[1], quality = entry[2] or 1, drop = entry[4], quest = entry[5], id = entry[6],
            icon = entry[3] and ("Interface\\Icons\\" .. entry[3]) or nil,
        }
        local lookup = r.id or r.name
        if r.id and C_Item and C_Item.GetItemIconByID then
            local icon = C_Item.GetItemIconByID(r.id)
            if icon then r.icon = icon end
        end
        if lookup and C_Item and C_Item.GetItemInfo then
            local name, link, quality, _, _, _, subType, _, equipLoc, icon = C_Item.GetItemInfo(lookup)
            if name and (r.id or name == r.name) then
                r.name, r.link, r.quality = name, link, quality or r.quality
                r.icon = icon or r.icon
                if equipLoc and equipLoc ~= "" and _G[equipLoc] then r.slot = _G[equipLoc] end
                if subType and r.slot then r.armorType = subType end
            elseif r.id and not name then
                pendingItems[r.id] = true
                if C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(r.id) end
            end
        end
        r.icon = r.icon or "Interface\\Icons\\INV_Misc_QuestionMark"
        return r
    end

    local function GetLootRow(i)
        local row = lootRows[i]
        if row then return row end
        row = CreateFrame("Button", nil, lootScroll.child)
        row:SetSize(321, 45)
        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")

        row.icon = row:CreateTexture(nil, "BACKGROUND")
        row.icon:SetSize(42, 42)
        row.icon:SetPoint("TOPLEFT", 2, -2)
        row.bossTexture = NewTex(row, "BORDER", "DungeonLoot")
        row.bossTexture:SetPoint("LEFT")
        row.bosslessTexture = NewTex(row, "BORDER", "LootFrame")
        row.bosslessTexture:SetPoint("LEFT")

        row.name = row:CreateFontString(nil, "OVERLAY", "GameFontNormalMed3")
        row.name:SetSize(250, 12)
        row.name:SetJustifyH("LEFT")
        row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 7, -7)

        row.armorType = row:CreateFontString(nil, "OVERLAY", "GameFontBlack")
        row.armorType:SetJustifyH("RIGHT")
        row.armorType:SetPoint("BOTTOMRIGHT", row.name, "TOPLEFT", 264, -30)
        row.armorType:SetTextColor(unpack(BROWN))

        row.slot = row:CreateFontString(nil, "OVERLAY", "GameFontBlack")
        row.slot:SetJustifyH("LEFT")
        row.slot:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 7, 5)
        row.slot:SetTextColor(unpack(BROWN))

        row.boss = row:CreateFontString(nil, "OVERLAY", "GameFontBlack")
        row.boss:SetJustifyH("LEFT")
        row.boss:SetPoint("TOPLEFT", row.icon, "BOTTOMLEFT", 0, -3)
        row.boss:SetTextColor(unpack(BROWN))

        row.IconBorder = row:CreateTexture(nil, "OVERLAY", nil, 1)
        row.IconBorder:SetTexture("Interface\\Common\\WhiteIconFrame")
        row.IconBorder:SetAllPoints(row.icon)

        row:SetScript("OnEnter", function(self)
            local it = self.item
            if not it then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            if it.id then
                GameTooltip:SetItemByID(it.id)
            elseif it.link then
                GameTooltip:SetHyperlink(it.link)
            else
                GameTooltip:SetText(it.name or "", QualityColor(it.quality))
                if it.quest then GameTooltip:AddLine(L.QUEST_ITEM, 1, 1, 1) end
            end
            if it.drop and opt.showDrops then
                GameTooltip:AddLine(string.format(L.DROP, FormatDrop(it.drop)), 1, 0.82, 0)
            else
                GameTooltip:AddLine(L.UNKNOWN_DROP, 0.6, 0.6, 0.6)
            end
            if self.bossName and not state.boss then
                GameTooltip:AddLine(string.format(L.DROPS_FROM, self.bossName), 0.8, 0.8, 0.8)
            end
            GameTooltip:Show()
        end)
        row:SetScript("OnLeave", function() GameTooltip:Hide(); ResetCursor() end)
        row:SetScript("OnClick", function(self)
            local it = self.item
            local link = it and (it.link or (it.id and select(2, C_Item.GetItemInfo(it.id))))
            if link and HandleModifiedItemClick then
                HandleModifiedItemClick(link)
            end
        end)
        lootRows[i] = row
        return row
    end

    local lootHeaders = {}
    info.lootHeaders = lootHeaders
    function J.RefreshLoot(keep)
        local inst = state.instance
        local entries = {}
        if inst then
            if state.boss then
                -- Loot can be split by which creature drops it (entry[7]), e.g. the
                -- Ring of Law champions, with a "Shared" section for common drops.
                local lastGroup
                for _, e in ipairs(state.boss.loot or {}) do
                    if LootPasses(e) then
                        if e[7] and e[7] ~= lastGroup then
                            lastGroup = e[7]
                            entries[#entries + 1] = { header = (e[7] == "Shared") and L.SHARED or e[7] }
                        end
                        entries[#entries + 1] = { e = e }
                    end
                end
            else
                for _, boss in ipairs(inst.bosses) do
                    for _, e in ipairs(boss.loot or {}) do
                        if LootPasses(e) then
                            local from = (e[7] and e[7] ~= "Shared") and e[7] or BName(boss)
                            entries[#entries + 1] = { e = e, boss = from }
                        end
                    end
                end
            end
        end
        lootEmpty:SetShown(#entries == 0)
        if lootContainer.classFilter then pcall(lootContainer.classFilter.GenerateMenu, lootContainer.classFilter) end
        if lootContainer.slotFilter then pcall(lootContainer.slotFilter.GenerateMenu, lootContainer.slotFilter) end
        local y = 0
        local bossView = state.boss ~= nil
        local nRows, nHeaders = 0, 0
        for _, data in ipairs(entries) do
          if data.header then
            nHeaders = nHeaders + 1
            local h = lootHeaders[nHeaders]
            if not h then
                h = CreateFrame("Frame", nil, lootScroll.child)
                h:SetSize(320, 30)
                h.bar = NewTex(h, "ARTWORK", "HeaderOverview")
                h.bar:SetPoint("LEFT", -3, 0)
                h.text = h:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                h.text:SetPoint("LEFT", 10, 1)
                h.text:SetTextColor(0.929, 0.788, 0.620)
                lootHeaders[nHeaders] = h
            end
            h.text:SetText(data.header)
            h:ClearAllPoints()
            h:SetPoint("TOPLEFT", 2, -(y + 4))
            h:Show()
            y = y + 36
          else
            nRows = nRows + 1
            local i = nRows
            local row = GetLootRow(i)
            local it = ResolveItem(data.e)
            row.item = it
            row.bossName = data.boss
            row.icon:SetTexture(it.icon)
            row.name:SetText(it.name or "")
            row.name:SetTextColor(QualityColor(it.quality))
            if it.link then
                row.slot:SetText(it.slot or (it.quest and L.QUEST_ITEM) or "")
                row.armorType:SetText(it.armorType or (it.drop and opt.showDrops and string.format(L.DROP_SHORT, FormatDrop(it.drop))) or "")
            else
                row.slot:SetText(it.quest and L.QUEST_ITEM or "")
                row.armorType:SetText(it.drop and opt.showDrops and string.format(L.DROP_SHORT, FormatDrop(it.drop)) or "")
            end
            if it.quality and it.quality >= 2 then
                row.IconBorder:SetVertexColor(QualityColor(it.quality))
                row.IconBorder:Show()
            else
                row.IconBorder:Hide()
            end
            if bossView then
                row:SetHeight(45)
                row.boss:Hide(); row.bossTexture:Hide(); row.bosslessTexture:Show()
            else
                row:SetHeight(64)
                row.boss:SetText(string.format(L.DROPS_FROM, data.boss or ""))
                row.boss:Show(); row.bossTexture:Show(); row.bosslessTexture:Hide()
            end
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -y)
            row:Show()
            y = y + (bossView and 45 or 64)
          end
        end
        for i = nRows + 1, #lootRows do lootRows[i]:Hide() end
        for i = nHeaders + 1, #lootHeaders do lootHeaders[i]:Hide() end
        lootScroll:SetContentHeight(y + 5, keep)
    end

    local itemEvents = CreateFrame("Frame")
    itemEvents:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    itemEvents:SetScript("OnEvent", function(_, _, itemID)
        if itemID and pendingItems[itemID] then
            pendingItems[itemID] = nil
            if not itemEvents.queued then
                itemEvents.queued = true
                C_Timer.After(0.1, function()
                    itemEvents.queued = nil
                    if lootContainer:IsVisible() then J.RefreshLoot(true) end
                end)
            end
        end
    end)

    ---------------------------------------------------------------------------
    -- Model page
    ---------------------------------------------------------------------------
    local modelFrame = CreateFrame("Frame", nil, info)
    modelFrame:SetSize(390, 423)
    modelFrame:SetPoint("BOTTOMRIGHT", -3, 1)
    modelFrame:SetFrameLevel(info:GetFrameLevel() + 6)
    modelFrame.dungeonBG = modelFrame:CreateTexture(nil, "BACKGROUND", nil, 1)
    modelFrame.dungeonBG:SetSize(394, 425)
    modelFrame.dungeonBG:SetPoint("BOTTOMLEFT", 0, -2)
    modelFrame.dungeonBG:SetTexCoord(0.76953125, 0, 0, 0.830078125)

    local model = CreateFrame("PlayerModel", nil, modelFrame)
    model:SetPoint("TOPLEFT", 4, -4)
    model:SetPoint("BOTTOMRIGHT", -4, 4)
    model:EnableMouse(true)
    model:EnableMouseWheel(true)
    model.rotation = 0.6
    model.zoom = 0
    model:SetScript("OnMouseDown", function(self, button)
        if button == "LeftButton" then self.dragX = GetCursorPosition() end
    end)
    model:SetScript("OnMouseUp", function(self) self.dragX = nil end)
    model:SetScript("OnUpdate", function(self)
        if self.dragX then
            local x = GetCursorPosition()
            self.rotation = self.rotation + (x - self.dragX) * 0.01
            self.dragX = x
            self:SetFacing(self.rotation)
        end
    end)
    model:SetScript("OnMouseWheel", function(self, delta)
        self.zoom = math.max(0, math.min(0.8, self.zoom + delta * 0.1))
        self:SetPortraitZoom(self.zoom)
    end)
    modelFrame.model = model

    -- Auto-fit viewer: a ModelScene whose camera is placed from the model's own
    -- bounding box, so large creatures (dragons, giants) fit inside the frame.
    -- Falls back to the PlayerModel above if the client can't do this.
    local scene, actor
    do
        local ok, s = pcall(CreateFrame, "ModelScene", nil, modelFrame)
        if ok and s and s.CreateActor and s.SetCameraPosition then
            local ok2, a = pcall(s.CreateActor, s)
            if ok2 and a and a.GetActiveBoundingBox and a.SetModelByCreatureDisplayID then
                scene, actor = s, a
            else
                s:Hide()
            end
        end
    end
    local function BoundingBox()
        local ok, a, b, c, d, e, g = pcall(actor.GetActiveBoundingBox, actor)
        if not ok or a == nil then return end
        if type(a) == "table" then
            if not b then return end
            return a.x, a.y, a.z, b.x, b.y, b.z
        end
        return a, b, c, d, e, g
    end
    local function ApplySceneCamera()
        local d = scene.baseDist * (1 - scene.zoom)
        -- Zooming in also moves the view up toward the head.
        local z = scene.centerZ + (scene.topZ - scene.centerZ) * scene.zoom * 0.7
        scene:SetCameraPosition(d, 0, z)
        -- A pure rotation (yaw half a turn, looking back along -X). Building the
        -- orientation from axis vectors mirrored the view and turned the
        -- textures inside out.
        if scene.SetCameraOrientationByYawPitchRoll then
            scene:SetCameraOrientationByYawPitchRoll(math.pi, 0, 0)
        else
            scene:SetCameraOrientationByAxisVectors(-1, 0, 0, 0, -1, 0, 0, 0, 1)
        end
        -- Yaw 0 faces the actor's front toward the camera on +X.
        actor:SetYaw(scene.rotation)
    end
    local function FitScene()
        local x1, y1, z1, x2, y2, z2 = BoundingBox()
        if not z2 or (z2 - z1) <= 0.01 then return false end
        local h = z2 - z1
        local w = math.max(x2 - x1, y2 - y1)
        local fov = (scene.GetCameraFieldOfView and scene:GetCameraFieldOfView()) or math.rad(30)
        local fw, fh = scene:GetSize()
        local aspect = (fw and fh and fh > 0) and fw / fh or 1
        -- Fit the larger of height and width inside the narrower side of the
        -- frame, whichever axis the field of view applies to.
        local half = math.max(h / 2, w / 2) * math.max(1, 1 / aspect, aspect)
        scene.baseDist = half / math.tan(fov / 2) * 1.25 + w / 2
        scene.centerZ = (z1 + z2) / 2
        scene.topZ = z2 - h * 0.1
        scene.fitted = true
        ApplySceneCamera()
        return true
    end
    if scene then
        scene:SetPoint("TOPLEFT", 4, -4)
        scene:SetPoint("BOTTOMRIGHT", -4, 4)
        scene:SetFrameLevel(model:GetFrameLevel())
        if scene.SetCameraFieldOfView then scene:SetCameraFieldOfView(math.rad(30)) end
        if scene.SetCameraNearClip then scene:SetCameraNearClip(0.01) end
        if scene.SetCameraFarClip then scene:SetCameraFarClip(2000) end
        scene:EnableMouse(true)
        scene:EnableMouseWheel(true)
        scene.rotation, scene.zoom = 0.6, 0
        scene:SetScript("OnMouseDown", function(self, button)
            if button == "LeftButton" then self.dragX = GetCursorPosition() end
        end)
        scene:SetScript("OnMouseUp", function(self) self.dragX = nil end)
        scene:SetScript("OnUpdate", function(self, elapsed)
            if not self.fitted and self.pending then
                self.wait = (self.wait or 0) + (elapsed or 0)
                if FitScene() then
                    self.pending = nil
                    self:SetAlpha(1)
                elseif self.wait > 3 then
                    -- Couldn't measure this model: show it in the PlayerModel instead.
                    self.pending = nil
                    self:Hide()
                    model:Show()
                    if self.display then model:SetDisplayInfo(self.display) end
                    model:SetFacing(model.rotation)
                    model:SetPortraitZoom(0)
                end
            end
            if self.dragX and self.fitted then
                local x = GetCursorPosition()
                self.rotation = self.rotation + (x - self.dragX) * 0.01
                self.dragX = x
                actor:SetYaw(self.rotation)
            end
        end)
        scene:SetScript("OnMouseWheel", function(self, delta)
            if not self.fitted then return end
            self.zoom = math.max(0, math.min(0.6, self.zoom + delta * 0.1))
            ApplySceneCamera()
        end)
        scene:Hide()
    end
    modelFrame.scene = scene

    local overlay = CreateFrame("Frame", nil, modelFrame)
    overlay:SetAllPoints()
    overlay:SetFrameLevel(model:GetFrameLevel() + 5)
    local paper = overlay:CreateTexture(nil, "OVERLAY")
    paper:SetTexture(EJDIR .. "UI-EJ-BossModelPaperFrame")
    paper:SetSize(393, 424)
    paper:SetPoint("BOTTOMRIGHT", 3, 0)
    paper:SetTexCoord(0.767578125, 0, 0, 0.828125)
    local nameShadow = NewTex(overlay, "OVERLAY", "BossNameShadow", 1)
    nameShadow:SetPoint("BOTTOM", 0, -2)
    modelFrame.imageTitle = overlay:CreateFontString(nil, "OVERLAY", "QuestTitleFontBlackShadow")
    modelFrame.imageTitle:SetSize(380, 10)
    modelFrame.imageTitle:SetPoint("BOTTOM", 0, 6)

    local function SetModel(display, npc, name)
        model:ClearModel()
        if scene then
            if opt.fitModels and display then
                model:Hide()
                scene:Show()
                scene:SetAlpha(0)
                scene.fitted, scene.pending, scene.wait = nil, true, 0
                scene.display = display
                scene.rotation, scene.zoom = 0.6, 0
                actor:ClearModel()
                actor:SetPosition(0, 0, 0)
                actor:SetYaw(scene.rotation)
                actor:SetModelByCreatureDisplayID(display)
                modelFrame.imageTitle:SetText(name or "")
                return
            end
            scene:Hide()
            scene.pending = nil
            model:Show()
        end
        if display then
            model:SetDisplayInfo(display)
        elseif npc then
            model:SetCreature(npc)
        end
        model.rotation = 0.6
        model.zoom = 0
        model:SetFacing(model.rotation)
        model:SetPortraitZoom(0)
        modelFrame.imageTitle:SetText(name or "")
    end

    -- Retail-style creature buttons: one bust per creature of a multi-creature
    -- encounter, stacked down the left of the model. Click one to view it.
    local creatureButtons = {}
    modelFrame.creatureButtons = creatureButtons
    info.modelFrame = modelFrame
    -- Retail's creature button: a round portrait in the ornate gold ring from
    -- the journal textures. The selected creature's button is larger.
    local RING_COORDS = { 256 / 512, 320 / 512, 20 / 1024, 84 / 1024 }  -- 64x64, ring centre at (36, 32.5)
    local SEL_SCALE, UNSEL_SCALE = 1, 0.8
    local function LayoutCreatureButtons(n, selected)
        local cy = 4
        local prevR
        for i = 1, n do
            local btn = creatureButtons[i]
            local sc = (i == selected) and SEL_SCALE or UNSEL_SCALE
            local r = 21 * sc
            cy = prevR and (cy + prevR + r + 7) or (cy + r + 6)
            prevR = r
            btn:SetSize(64 * sc, 64 * sc)
            btn.portrait:SetSize(38 * sc, 38 * sc)
            btn.portrait:ClearAllPoints()
            btn.portrait:SetPoint("CENTER", btn, "TOPLEFT", 36 * sc, -32.5 * sc)
            btn:ClearAllPoints()
            -- Place the ring centre at (36, -cy) from the model frame's top left.
            btn:SetPoint("TOPLEFT", modelFrame, "TOPLEFT", 40 - 36 * sc, -(cy + 4 - 32.5 * sc))
        end
    end
    local function SelectCreature(boss, index)
        local list = BossCreatures(boss)
        local c = list and list[index]
        if not c then return end
        boss.creatureIndex = index
        local n = #list
        for i, btn in ipairs(creatureButtons) do
            local on = (i == index) and btn:IsShown()
            local v = on and 1 or 0.8
            btn.portrait:SetVertexColor(v, v, v)
            btn.ring:SetVertexColor(v, v, v)
        end
        LayoutCreatureButtons(n, index)
        SetModel(c.display, c.npc, c.name)
    end
    local function GetCreatureButton(i)
        local btn = creatureButtons[i]
        if btn then return btn end
        btn = CreateFrame("Button", nil, overlay)
        btn:SetSize(64, 64)
        btn:SetFrameLevel(overlay:GetFrameLevel() + 2)
        btn.portrait = btn:CreateTexture(nil, "ARTWORK")
        btn.portrait:SetSize(38, 38)
        if btn.CreateMaskTexture then
            local mask = btn:CreateMaskTexture()
            mask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            mask:SetAllPoints(btn.portrait)
            btn.portrait:AddMaskTexture(mask)
            btn.mask = mask
        end
        btn.ring = btn:CreateTexture(nil, "OVERLAY")
        btn.ring:SetTexture(EJTEX)
        btn.ring:SetTexCoord(unpack(RING_COORDS))
        btn.ring:SetAllPoints()
        btn.hl = btn:CreateTexture(nil, "HIGHLIGHT")
        btn.hl:SetTexture(EJTEX)
        btn.hl:SetTexCoord(unpack(RING_COORDS))
        btn.hl:SetAllPoints()
        btn.hl:SetBlendMode("ADD")
        btn.hl:SetAlpha(0.45)
        btn:SetScript("OnClick", function(self)
            if state.boss then
                SelectCreature(state.boss, self.index)
                PlaySnd("IG_MAINMENU_OPTION_CHECKBOX_ON")
            end
        end)
        btn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(self.name or "")
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", GameTooltip_Hide)
        creatureButtons[i] = btn
        return btn
    end

    local function ShowModel(boss)
        local list = BossCreatures(boss)
        local n = list and #list or 0
        for i = 1, n do
            local c = list[i]
            local btn = GetCreatureButton(i)
            btn.index, btn.name = i, c.name
            btn.portrait:SetTexCoord(0, 1, 0, 1)
            -- The game has no ready-made portraits for creatures that are new in
            -- Forever (it shows a "?"), so new dungeons use the boss's own bust,
            -- cropped to the face.
            -- A portrait chosen in the data (boss.icon) wins over DungeonSmart's own.
            local own = (boss.icon and c.icon == boss.icon and c.icon)
                or (c.npc and EJ.portraits and EJ.portraits[c.npc])
            if boss.instance and boss.instance.new and (own or (c.icon and type(c.icon) == "string")) then
                btn.portrait:SetTexture(own or c.icon)
                btn.portrait:SetTexCoord(0.234375, 0.640625, 0, 0.8125)
            elseif c.display and SetPortraitTextureFromCreatureDisplayID then
                SetPortraitTextureFromCreatureDisplayID(btn.portrait, c.display)
            elseif c.icon then
                -- A 128x64 journal bust: use the square around the face.
                btn.portrait:SetTexture(c.icon)
                btn.portrait:SetTexCoord(0.25, 0.75, 0, 1)
            else
                btn.portrait:SetTexture(EJDIR .. "UI-EJ-BOSS-Default")
                btn.portrait:SetTexCoord(0.25, 0.75, 0, 1)
            end
            btn:Show()
        end
        for i = n + 1, #creatureButtons do creatureButtons[i]:Hide() end
        if n > 0 then
            local index = boss.creatureIndex
            if not index or index > n then index = 1 end
            SelectCreature(boss, index)
        else
            SetModel(BossDisplay(boss), BossNPC(boss), boss.name)
        end
    end

    ---------------------------------------------------------------------------
    -- Page switching
    ---------------------------------------------------------------------------
    function J.SetInfoTab(id)
        state.infoTab = id
        for i, tab in ipairs(info.tabs) do
            local on = (i == id)
            tab.selected:SetShown(on)
            tab.unselected:SetShown(not on)
            if on then tab:LockHighlight() else tab:UnlockHighlight() end
        end
        local boss = state.boss
        overview:Hide(); details:Hide(); lootContainer:Hide(); modelFrame:Hide(); instPage:Hide()
        info.rightShadow:Show()
        info.encounterTitle:SetShown(boss ~= nil)

        if id == 1 then
            if boss then overview:Show() else instPage:Show(); info.rightShadow:Hide() end
        elseif id == 2 then
            lootContainer:Show()
            info.encounterTitle:Hide()
            J.RefreshLoot()
        elseif id == 3 then
            details:Show()
            J.LayoutAbilities()
        elseif id == 4 then
            modelFrame:Show()
            info.rightShadow:Hide()
            info.encounterTitle:Hide()
            if boss then ShowModel(boss) end
        end
    end

    local function UpdateTabStates()
        local inst, boss = state.instance, state.boss
        local hasLoot = false
        if boss then
            hasLoot = boss.loot and #boss.loot > 0
        elseif inst then
            for _, b in ipairs(inst.bosses) do
                if b.loot and #b.loot > 0 then hasLoot = true break end
            end
        end
        SetTabEnabled(info.tabs[1], true)
        SetTabEnabled(info.tabs[2], hasLoot and true or false)
        local abilities = boss and J.BossAbilities(boss)
        SetTabEnabled(info.tabs[3], (abilities and #abilities > 0) and true or false)
        SetTabEnabled(info.tabs[4], (boss and BossHasModel(boss)) and true or false)
        if not info.tabs[state.infoTab]:IsEnabled() then state.infoTab = 1 end
    end

    local function UpdateNavBar()
        if not navBar or not navBar.navList then return end
        NavBar_Reset(navBar)
        local inst = state.instance
        if inst then
            NavBar_AddButton(navBar, { name = IName(inst), OnClick = function() J.ShowInstance(inst) end })
            if state.boss then
                local boss = state.boss
                NavBar_AddButton(navBar, { name = BName(boss), OnClick = function() J.ShowBoss(boss) end })
            end
            if state.page == "map" then
                NavBar_AddButton(navBar, { name = L.MAP, OnClick = function() J.ShowMap(inst) end })
            end
        elseif state.page == "options" then
            NavBar_AddButton(navBar, { name = L.OPTIONS, OnClick = function() J.ShowOptions() end })
        end
    end

    function J.ShowHome()
        if J.HideExtraPages then J.HideExtraPages() end
        state.instance, state.boss = nil, nil
        enc:Hide()
        grid:Show()
        J.RefreshGrid()
        UpdateNavBar()
        if J.UpdateBottomTabs then J.UpdateBottomTabs() end
    end

    function J.ShowInstance(inst)
        if not inst then return end
        local sameInstance = state.instance == inst
        if J.HideExtraPages then J.HideExtraPages() end
        state.instance, state.boss = inst, nil
        grid:Hide()
        enc:Show()

        instPage.title:SetText(IName(inst))
        instPage.titleBG:SetWidth(instPage.title:GetStringWidth() + 80)
        do
            local tex, l, r, t, b = InstanceLoreArt(inst)
            instPage.loreBG:SetTexture(tex)
            instPage.loreBG:SetTexCoord(l, r, t, b)
        end
        info.instanceTitle:SetText(IName(inst))
        do
            local tex, l, r, t, b = InstanceIconArt(inst)
            instBtn.icon:SetTexture(tex)
            instBtn.icon:SetTexCoord(l, r, t, b)
        end
        if inst.loading and not inst.bgArt then
            modelFrame.dungeonBG:SetTexture(inst.loading)
            modelFrame.dungeonBG:SetTexCoord(LoadingCoords(394, 425))
        else
            modelFrame.dungeonBG:SetTexture(InstanceBgArt(inst))
            modelFrame.dungeonBG:SetTexCoord(0.76953125, 0, 0, 0.830078125)
        end
        J.UpdateMapButton(inst)

        local ejd = inst.ej and inst.ej.desc ~= "" and inst.ej.desc or nil
        local lore = (inst.desc and TX(inst.desc)) or (not ENGLISH and ejd) or ejd or ""
        local header = {}
        if inst.minLevel then header[#header + 1] = J.LevelText(inst) end
        if inst.players then header[#header + 1] = string.format(L.PLAYERS, inst.players) end
        if inst.zone then header[#header + 1] = inst.locZone or inst.zone end
        local text = lore
        if #header > 0 then text = table.concat(header, "  |  ") .. "\n\n" .. lore end
        if inst.note then
            -- A gameplay note under the lore, e.g. Dire Maul North's Tribute Run.
            text = text .. "\n\n|cff5c2a06" .. TX(inst.note[1] or "") .. "|r\n" .. TX(inst.note[2] or "")
        end
        if inst.preliminary then text = text .. "\n\n" .. (inst.kind == "raid" and L.PRELIM_RAID or L.PRELIM) end
        loreScroll.text:SetText(text)
        loreScroll:SetContentHeight(loreScroll.text:GetStringHeight() + 4)

        RefreshBossList(sameInstance)
        if state.infoTab ~= 2 then state.infoTab = 1 end
        UpdateTabStates()
        J.SetInfoTab(state.infoTab)
        UpdateNavBar()
    end

    function J.ShowBoss(boss)
        if not boss then return end
        if state.instance ~= boss.instance then J.ShowInstance(boss.instance) end
        if J.HideExtraPages then J.HideExtraPages() end
        state.boss = boss
        RefreshBossList(true)

        info.encounterTitle:SetText(BName(boss))
        local ejd = boss.ej and boss.ej.desc ~= "" and boss.ej.desc or nil
        local lore = (boss.desc and TX(boss.desc)) or (not ENGLISH and ejd) or ejd or ""
        ovc.lore:SetText(lore)

        J.LayoutOverview()

        UpdateTabStates()
        J.SetInfoTab(state.infoTab)
        UpdateNavBar()
    end


    ---------------------------------------------------------------------------
    -- Dungeon map viewer ("Show Map" option). Fills the journal like retail's
    -- map, with a level dropdown for dungeons that span several maps.
    ---------------------------------------------------------------------------
    local mapView = CreateFrame("Frame", nil, f)
    mapView:SetPoint("TOPLEFT", inset, "TOPLEFT", 3, -3)
    mapView:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -3, 3)
    mapView:Hide()
    f.mapView = mapView
    local mapBG = mapView:CreateTexture(nil, "BACKGROUND")
    mapBG:SetAllPoints()
    mapBG:SetColorTexture(0, 0, 0, 1)

    local clip = CreateFrame("Frame", nil, mapView)
    clip:SetAllPoints()
    if clip.SetClipsChildren then clip:SetClipsChildren(true) end
    local holder = CreateFrame("Frame", nil, clip)
    holder.tex = holder:CreateTexture(nil, "ARTWORK")
    holder.tex:SetAllPoints()
    mapView.holder = holder

    -- Tiles for levels drawn from the game's own map art
    local tiles, tileInfo = {}, nil
    local function LayoutTiles(W, H)
        if not tileInfo then return end
        local L = tileInfo.layer
        local lw, lh = tonumber(L.layerWidth) or 1002, tonumber(L.layerHeight) or 668
        local tw, th = tonumber(L.tileWidth) or 256, tonumber(L.tileHeight) or 256
        local cols = math.max(1, math.ceil(lw / tw))
        local sx, sy = W / lw, H / lh
        for i, t in ipairs(tiles) do
            if t:IsShown() then
                local col, row = (i - 1) % cols, math.floor((i - 1) / cols)
                t:ClearAllPoints()
                t:SetSize(tw * sx, th * sy)
                t:SetPoint("TOPLEFT", holder, "TOPLEFT", col * tw * sx, -row * th * sy)
            end
        end
    end
    local function ShowTiles(art)
        tileInfo = art
        for i, t in ipairs(tiles) do t:Hide() end
        if not art then return end
        for i, fileID in ipairs(art.textures) do
            local t = tiles[i]
            if not t then
                t = holder:CreateTexture(nil, "ARTWORK")
                tiles[i] = t
            end
            t:SetTexture(fileID)
            t:SetTexCoord(0, 1, 0, 1)
            t:Show()
        end
    end

    local mv = { zoom = 1, x = 0, y = 0 }
    local MAP_ASPECT = 3 / 2
    local function MapBaseSize()
        local w, h = clip:GetSize()
        if not w or w < 10 then w, h = 786, 425 end
        local bw, bh = w, w / MAP_ASPECT
        if bh > h then bh = h; bw = h * MAP_ASPECT end
        return bw, bh, w, h
    end
    local function MapLayout()
        local bw, bh, w, h = MapBaseSize()
        local W, H = bw * mv.zoom, bh * mv.zoom
        local mx, my = math.max(0, (W - w) / 2), math.max(0, (H - h) / 2)
        mv.x = math.max(-mx, math.min(mx, mv.x))
        mv.y = math.max(-my, math.min(my, mv.y))
        holder:SetSize(W, H)
        holder:ClearAllPoints()
        holder:SetPoint("CENTER", clip, "CENTER", mv.x, mv.y)
        LayoutTiles(W, H)
    end
    local function MapReset()
        mv.zoom, mv.x, mv.y = 1, 0, 0
        MapLayout()
    end
    clip:EnableMouse(true)
    clip:EnableMouseWheel(true)
    clip:SetScript("OnMouseWheel", function(self, delta)
        local old = mv.zoom
        local new = math.max(1, math.min(4, old * (delta > 0 and 1.25 or 0.8)))
        if math.abs(new - old) < 0.001 then return end
        -- Zoom toward the cursor: keep the point under it in place.
        local cx, cy = GetCursorPosition()
        local sc = self:GetEffectiveScale()
        local ccx, ccy = self:GetCenter()
        local dx, dy = 0, 0
        if cx and ccx then dx, dy = cx / sc - ccx, cy / sc - ccy end
        mv.x = dx - (dx - mv.x) * new / old
        mv.y = dy - (dy - mv.y) * new / old
        mv.zoom = new
        MapLayout()
    end)
    clip:RegisterForDrag("LeftButton")
    clip:SetScript("OnDragStart", function(self)
        local sc = self:GetEffectiveScale()
        local sx, sy = GetCursorPosition()
        local ox, oy = mv.x, mv.y
        self:SetScript("OnUpdate", function()
            local cx, cy = GetCursorPosition()
            mv.x = ox + (cx - sx) / sc
            mv.y = oy + (cy - sy) / sc
            MapLayout()
        end)
    end)
    clip:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    clip:SetScript("OnMouseUp", function(_, button)
        if button == "RightButton" then MapReset() end
    end)
    clip:SetScript("OnSizeChanged", MapLayout)

    -- Level dropdown (retail world map style), only for multi-level dungeons
    local floorDD
    pcall(function()
        floorDD = CreateFrame("DropdownButton", nil, mapView, "WowStyle1DropdownTemplate")
        floorDD:SetPoint("TOPLEFT", 10, -10)
        floorDD:SetWidth(210)
        floorDD:SetFrameLevel(clip:GetFrameLevel() + 10)
    end)
    mapView.floorDropdown = floorDD

    local mapHint = mapView:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    mapHint:SetPoint("BOTTOM", 0, 6)
    mapHint:SetShadowColor(0, 0, 0, 1)
    mapHint:SetShadowOffset(1, -1)
    mapHint:SetText(L.MAP_HINT)
    local hintHolder = CreateFrame("Frame", nil, mapView)
    hintHolder:SetFrameLevel(clip:GetFrameLevel() + 10)
    mapHint:SetParent(hintHolder)

    function J.SetMapFloor(index)
        local inst = state.instance
        local list = inst and J.MapFloors(inst)
        if not list or #list == 0 then return end
        local data = { floors = list }
        index = math.max(1, math.min(#data.floors, index or 1))
        local fl = data.floors[index]
        state.mapFloor = index
        db.mapFloor[inst.key] = index
        if fl.file then
            ShowTiles(nil)
            holder.tex:SetTexture(fl.file)
            holder.tex:SetTexCoord(0, fl.r or 1, 0, fl.b or 1)
            holder.tex:Show()
        else
            holder.tex:Hide()
            ShowTiles(ClientMapArt(fl.uiMap))
        end
        MapReset()
        if floorDD then
            floorDD:SetShown(#data.floors > 1)
            if #data.floors > 1 then
                floorDD:SetupMenu(function(_, root)
                    for i, x in ipairs(data.floors) do
                        root:CreateRadio(x.name or (L.MAP .. " " .. i),
                            function(v) return state.mapFloor == v end,
                            function(v) J.SetMapFloor(v) end, i)
                    end
                end)
            end
        end
    end

    -- Which level to open on: the one the player is standing on, else the last one viewed.
    local function StartFloor(inst, data)
        local here = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
        if here then
            for i, fl in ipairs(data.floors) do
                if fl.uiMap and fl.uiMap == here then return i end
            end
        end
        local saved = db.mapFloor[inst.key]
        if type(saved) == "number" and data.floors[saved] then return saved end
        return 1
    end

    mapView.SetFloor = function(_, i) J.SetMapFloor(i) end

    function J.ShowMap(inst)
        inst = inst or state.instance
        local list = inst and J.MapFloors(inst)
        if not list or #list == 0 then return end
        local data = { floors = list }
        if state.instance ~= inst then J.ShowInstance(inst) end
        grid:Hide(); enc:Hide()
        if f.optionsPage then f.optionsPage:Hide() end
        state.page = "map"
        mapView:Show()
        J.SetMapFloor(StartFloor(inst, data))
        UpdateNavBar()
        PlaySnd("IG_QUEST_LOG_OPEN")
    end

    ---------------------------------------------------------------------------
    -- Options page (bottom "Options" tab)
    ---------------------------------------------------------------------------
    local optPage = CreateFrame("Frame", nil, f)
    optPage:SetPoint("TOPLEFT", inset, "TOPLEFT", 3, -3)
    optPage:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -3, 3)
    optPage:Hide()
    f.optionsPage = optPage
    optPage.bg = optPage:CreateTexture(nil, "BACKGROUND")
    optPage.bg:SetTexture(EJDIR .. "UI-EJ-JournalBG")
    optPage.bg:SetTexCoord(0, 0.766601562, 0, 0.830078125)
    optPage.bg:SetAllPoints()

    local function OptHeader(text, x, y)
        local fs = optPage:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
        fs:SetPoint("TOPLEFT", x, y)
        fs:SetText(text)
        fs:SetTextColor(0.20, 0.10, 0.00)
        fs:SetShadowColor(0.78, 0.62, 0.40, 0.6)   -- light tan, like the parchment's lighter areas
        fs:SetShadowOffset(1, -1)
        local line = optPage:CreateTexture(nil, "ARTWORK")
        line:SetColorTexture(0.20, 0.10, 0.00, 0.6)
        line:SetHeight(1)
        line:SetPoint("TOPLEFT", fs, "BOTTOMLEFT", 0, -3)
        line:SetWidth(330)
        return fs
    end

    local optControls = {}
    local function OptCheck(x, y, label, tip, get, set)
        local cb = CreateFrame("CheckButton", nil, optPage, "UICheckButtonTemplate")
        cb:SetSize(26, 26)
        cb:SetPoint("TOPLEFT", x, y)
        cb.label = optPage:CreateFontString(nil, "ARTWORK", "GameFontBlack")
        cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 1)
        cb.label:SetText(label)
        cb.label:SetTextColor(0.13, 0.07, 0.01)
        cb:SetScript("OnClick", function(self)
            set(self:GetChecked() and true or false)
            PlaySnd(self:GetChecked() and "IG_MAINMENU_OPTION_CHECKBOX_ON" or "IG_MAINMENU_OPTION_CHECKBOX_OFF")
        end)
        cb:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(label, 1, 1, 1)
            GameTooltip:AddLine(tip, nil, nil, nil, true)
            GameTooltip:Show()
        end)
        cb:SetScript("OnLeave", GameTooltip_Hide)
        cb.Refresh = function(self) self:SetChecked(get() and true or false) end
        optControls[#optControls + 1] = cb
        return cb
    end

    local function OptDropdown(x, y, label, width, choices, get, set)
        local fs = optPage:CreateFontString(nil, "ARTWORK", "GameFontBlack")
        fs:SetPoint("TOPLEFT", x + 4, y)
        fs:SetText(label)
        fs:SetTextColor(0.13, 0.07, 0.01)
        local dd
        pcall(function()
            dd = CreateFrame("DropdownButton", nil, optPage, "WowStyle1DropdownTemplate")
            dd:SetPoint("TOPLEFT", fs, "BOTTOMLEFT", -2, -4)
            dd:SetWidth(width)
            dd:SetupMenu(function(_, root)
                for _, c in ipairs(choices) do
                    root:CreateRadio(c[2], function(v) return get() == v end, function(v) set(v) end, c[1])
                end
            end)
            dd.Refresh = function(self) pcall(self.GenerateMenu, self) end
            optControls[#optControls + 1] = dd
        end)
        return dd
    end

    local LX, RX = 30, 410

    -- Journal
    OptHeader(L.OPT_JOURNAL, LX, -46)
    OptCheck(LX, -74, L.OPT_NEW,
        L.OPT_NEW_TIP,
        function() return opt.newHighlight end,
        function(v) opt.newHighlight = v; J.RefreshGrid() end)
    OptCheck(LX, -102, L.OPT_DROPS,
        L.OPT_DROPS_TIP,
        function() return opt.showDrops end,
        function(v) opt.showDrops = v end)
    OptCheck(LX, -130, L.OPT_CURRENT,
        L.OPT_CURRENT_TIP,
        function() return opt.openCurrent end,
        function(v) opt.openCurrent = v end)
    OptCheck(LX, -158, L.OPT_REMEMBER,
        L.OPT_REMEMBER_TIP,
        function() return opt.rememberLast end,
        function(v) opt.rememberLast = v end)
    OptCheck(LX, -186, L.OPT_FIT,
        L.OPT_FIT_TIP,
        function() return opt.fitModels end,
        function(v) opt.fitModels = v end)
    OptDropdown(LX, -224, L.OPT_SORT, 160, {
        { "level", L.SORT_LEVEL }, { "name", L.SORT_NAME },
    }, function() return opt.sortBy end, function(v)
        opt.sortBy = v
        J.RefreshGrid()
    end)

    -- Window
    OptHeader(L.OPT_WINDOW, RX, -46)
    OptCheck(RX, -74, L.OPT_MINIMAP,
        L.OPT_MINIMAP_TIP,
        function() return not db.minimap.hide end,
        function(v) EJ:SetMinimapButtonShown(v) end)
    OptCheck(RX, -102, L.OPT_ESC,
        L.OPT_ESC_TIP,
        function() return opt.escClose end,
        function(v) opt.escClose = v; ApplyEscClose() end)
    OptCheck(RX, -130, L.OPT_LOCK,
        L.OPT_LOCK_TIP,
        function() return opt.lock end,
        function(v) opt.lock = v end)
    OptDropdown(RX, -168, L.OPT_SCALE, 160, {
        { 0.8, "80%" }, { 0.9, "90%" }, { 1, "100%" }, { 1.1, "110%" }, { 1.2, "120%" },
    }, function() return opt.scale end, function(v)
        opt.scale = v
        f:SetScale(v)
    end)
    local reset = CreateFrame("Button", nil, optPage, "UIPanelButtonTemplate")
    reset:SetSize(170, 24)
    reset:SetPoint("TOPLEFT", RX + 2, -236)
    reset:SetText(L.OPT_RESET)
    reset:SetScript("OnClick", function()
        db.pos = nil
        f:ClearAllPoints()
        f:SetPoint("CENTER")
    end)

    local version = optPage:CreateFontString(nil, "ARTWORK", "GameFontBlackSmall")
    version:SetPoint("BOTTOMRIGHT", -16, 12)
    version:SetTextColor(0.25, 0.15, 0.05)
    version:SetShadowColor(0.78, 0.62, 0.40, 0.6)   -- same light tan shadow as the headers
    version:SetShadowOffset(1, -1)
    local meta = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
    local ver = meta and meta("DungeonSmart", "Version") or ""
    version:SetText("DungeonSmart " .. (ver or ""))

    function J.ShowOptions()
        if J.HideExtraPages then J.HideExtraPages() end
        state.instance, state.boss = nil, nil
        grid:Hide(); enc:Hide()
        state.page = "options"
        for _, c in ipairs(optControls) do c:Refresh() end
        optPage:Show()
        UpdateNavBar()
        if J.UpdateBottomTabs then J.UpdateBottomTabs() end
    end

    function J.HideExtraPages()
        state.page = nil
        mapView:Hide()
        optPage:Hide()
    end

    ---------------------------------------------------------------------------
    -- Bottom tabs (Dungeons / Raids)
    ---------------------------------------------------------------------------
    f.Tabs = f.Tabs or {}
    local kinds = { "dungeon", "raid" }
    local tabLabels = { L.DUNGEONS, L.RAIDS }
    local bottomTabs = {}
    for i, kind in ipairs(kinds) do
        local tab = CreateFrame("Button", "DungeonSmartFrameTab" .. i, f, "PanelTabButtonTemplate")
        tab:SetID(i)
        tab:SetText(tabLabels[i])
        if i == 1 then
            tab:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 11, 2)
        else
            tab:SetPoint("LEFT", bottomTabs[i - 1], "RIGHT", 3, 0)
        end
        tab:SetScript("OnClick", function(self)
            J.SelectKind(kinds[self:GetID()])
            PlaySnd("IG_CHARACTER_INFO_TAB")
        end)
        if not tContains(f.Tabs, tab) then f.Tabs[#f.Tabs + 1] = tab end
        bottomTabs[i] = tab
    end
    -- Options tab, to the right of Raids
    do
        local i = #bottomTabs + 1
        local tab = CreateFrame("Button", "DungeonSmartFrameTab" .. i, f, "PanelTabButtonTemplate")
        tab:SetID(i)
        tab:SetText(L.OPTIONS)
        tab:SetPoint("LEFT", bottomTabs[i - 1], "RIGHT", 3, 0)
        tab:SetScript("OnClick", function()
            J.ShowOptions()
            PlaySnd("IG_CHARACTER_INFO_TAB")
        end)
        if not tContains(f.Tabs, tab) then f.Tabs[#f.Tabs + 1] = tab end
        bottomTabs[i] = tab
        f.optionsTab = tab
    end
    PanelTemplates_SetNumTabs(f, #bottomTabs)

    local function UpdateBottomTabs()
        for i, kind in ipairs(kinds) do
            local has = EJ.installed[kind] and #(EJ.lists[kind] or {}) > 0
            if has then PanelTemplates_EnableTab(f, i) else PanelTemplates_DisableTab(f, i) end
        end
        PanelTemplates_EnableTab(f, #kinds + 1)
        if state.page == "options" then
            PanelTemplates_SetTab(f, #kinds + 1)
        else
            for i, kind in ipairs(kinds) do
                if kind == state.kind then PanelTemplates_SetTab(f, i) end
            end
        end
    end
    J.UpdateBottomTabs = UpdateBottomTabs

    function J.SelectKind(kind)
        if J.HideExtraPages then J.HideExtraPages() end
        if not (EJ.installed[kind] and #(EJ.lists[kind] or {}) > 0) then
            kind = (kind == "raid") and "dungeon" or "raid"
        end
        state.kind = kind
        if f.SetTitle then f:SetTitle(kind == "raid" and L.RAID_TITLE or L.TITLE) end
        if grid.dropdown then
            -- The classic/new filter wording is dungeon specific; reset on switch
            state.filter = "all"
            pcall(grid.dropdown.GenerateMenu, grid.dropdown)
        end
        UpdateBottomTabs()
        J.ShowHome()
    end

    -- Home button of the nav bar
    if navBar then
        local okInit = pcall(NavBar_Initialize, navBar, "NavButtonTemplate",
            { name = L.HOME, OnClick = function() J.ShowHome() end }, navBar.home, navBar.overflow)
        if not okInit then navBar:Hide(); navBar = nil end
    end

    ---------------------------------------------------------------------------
    -- Learn creature IDs for the Model tab from units the player meets
    ---------------------------------------------------------------------------
    local bossLookup
    local function BuildBossLookup()
        bossLookup = {}
        for _, inst in pairs(EJ.instances) do
            for _, boss in ipairs(inst.bosses) do
                bossLookup[boss.name] = boss.name
                bossLookup[BName(boss)] = boss.name   -- the name this client shows
            end
        end
    end
    local function LearnUnit(unit)
        if InCombatLockdown and InCombatLockdown() then return end
        if not UnitExists(unit) or UnitIsPlayer(unit) then return end
        local ok, name = pcall(UnitName, unit)
        if not ok or not name or IsSecret(name) then return end
        if not bossLookup then BuildBossLookup() end
        if not bossLookup[name] then return end
        name = bossLookup[name]   -- saved under the boss's English data name
        local okG, guid = pcall(UnitGUID, unit)
        if not okG or not guid or IsSecret(guid) then return end
        local unitType, _, _, _, _, npcID = strsplit("-", guid)
        npcID = tonumber(npcID)
        if (unitType == "Creature" or unitType == "Vehicle") and npcID and db.npc[name] ~= npcID then
            db.npc[name] = npcID
        end
        if not db.display[name] then
            -- Read the creature's display ID through a hidden model
            EJ.probe = EJ.probe or CreateFrame("PlayerModel", nil, UIParent)
            local probe = EJ.probe
            probe:SetSize(1, 1); probe:SetPoint("TOPLEFT", -10, 10); probe:Show()
            local okU = pcall(probe.SetUnit, probe, unit)
            local okD, display = pcall(probe.GetDisplayInfo, probe)
            if okU and okD and display and display > 0 and not IsSecret(display) then
                db.display[name] = display
            end
        end
    end
    local learner = CreateFrame("Frame")
    learner:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
    learner:RegisterEvent("PLAYER_TARGET_CHANGED")
    learner:SetScript("OnEvent", function(_, event)
        LearnUnit(event == "UPDATE_MOUSEOVER_UNIT" and "mouseover" or "target")
    end)

    ---------------------------------------------------------------------------
    -- Data broker launcher + minimap icon (LibDataBroker-1.1 / LibDBIcon-1.0)
    ---------------------------------------------------------------------------
    -- Older builds stored a custom button angle; carry it over once.
    if db.minimap.angle and not db.minimap.minimapPos then db.minimap.minimapPos = db.minimap.angle end
    db.minimap.angle = nil

    local function OnLauncherClick(_, button)
        if button == "RightButton" and EJ.installed.raid then
            EJ:Toggle(state.kind == "dungeon" and "raid" or "dungeon")
        else
            EJ:Toggle()
        end
    end
    local function OnLauncherTooltip(tt)
        tt:AddLine(L.TITLE, 1, 1, 1)
        tt:AddLine(L.TT_LEFT, 0.8, 0.8, 0.8)
        if EJ.installed.raid then
            tt:AddLine(string.format(L.TT_RIGHT, state.kind == "dungeon" and L.RAIDS or L.DUNGEONS), 0.8, 0.8, 0.8)
        end
        tt:AddLine(L.TT_MINIMAP, 0.6, 0.6, 0.6)
    end

    local LibStub = _G.LibStub
    local LDB = LibStub and LibStub("LibDataBroker-1.1", true)
    local DBIcon = LibStub and LibStub("LibDBIcon-1.0", true)
    local launcher = LDB and (LDB:GetDataObjectByName("DungeonSmart") or LDB:NewDataObject("DungeonSmart", {
        type = "launcher",
        label = "DungeonSmart",
        text = "DungeonSmart",
        icon = "Interface\\EncounterJournal\\UI-EJ-PortraitIcon",
        OnClick = OnLauncherClick,
        OnTooltipShow = OnLauncherTooltip,
    }))
    if DBIcon and launcher and not DBIcon:IsRegistered("DungeonSmart") then
        DBIcon:Register("DungeonSmart", launcher, db.minimap)
    end

    ---------------------------------------------------------------------------
    -- Public API
    ---------------------------------------------------------------------------
    function EJ:Toggle(kind)
        if f:IsShown() and (not kind or kind == state.kind) then
            f:Hide()
            return
        end
        self:Open(kind)
    end

    -- The dungeon the player is standing in, if it is in the journal.
    local function CurrentInstance()
        if not (IsInInstance and IsInInstance()) then return nil end
        local here = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
        if here and EJ.maps then
            for key, data in pairs(EJ.maps) do
                for _, fl in ipairs(data.floors) do
                    if fl.uiMap == here and EJ.instances[key] then return EJ.instances[key] end
                end
            end
        end
        local name = GetInstanceInfo and GetInstanceInfo()
        if not name then return nil end
        local want = Normalize(name)
        for _, inst in pairs(EJ.instances) do
            if Normalize(inst.name) == want or (inst.locName and Normalize(inst.locName) == want) then return inst end
        end
        return nil
    end

    local openedOnce = false
    function EJ:Open(kind, instanceKey, bossIndex)
        Enrich()
        if not instanceKey and not f:IsShown() then
            local cur = opt.openCurrent and CurrentInstance()
            if cur and cur ~= state.instance and (not kind or cur.kind == kind) then
                instanceKey = cur.key
            elseif not openedOnce and opt.rememberLast and type(db.last) == "table" and db.last.key
                and EJ.instances[db.last.key] then
                instanceKey, bossIndex = db.last.key, db.last.boss
            end
        end
        openedOnce = true
        if kind and kind ~= state.kind then
            J.SelectKind(kind)
        elseif not state.instance then
            UpdateBottomTabs()
            J.RefreshGrid()
        end
        f:Show()
        if instanceKey and EJ.instances[instanceKey] then
            local inst = EJ.instances[instanceKey]
            if inst.kind ~= state.kind then J.SelectKind(inst.kind) end
            if bossIndex and inst.bosses[bossIndex] then
                J.ShowBoss(inst.bosses[bossIndex])
            else
                J.ShowInstance(inst)
            end
        end
    end

    function EJ:OnDataChanged()
        bossLookup = nil
        if f:IsShown() and not state.instance then J.RefreshGrid() end
        UpdateBottomTabs()
    end

    function EJ:SetMinimapButtonShown(show)
        db.minimap.hide = not show
        if DBIcon then
            if show then DBIcon:Show("DungeonSmart") else DBIcon:Hide("DungeonSmart") end
        end
    end

    ---------------------------------------------------------------------------
    -- Default key binding: Shift+J, like retail's Adventure Guide.
    -- Applied once per binding set (account or character). After that the
    -- player's own choice in Options > Keybindings always wins, including
    -- unbinding it.
    ---------------------------------------------------------------------------
    local DEFAULT_KEY, ACTION = "SHIFT-J", "DUNGEONSMART_TOGGLE"
    local function ApplyDefaultBinding()
        if not (SetBinding and GetBindingKey and GetCurrentBindingSet) then return true end
        if InCombatLockdown and InCombatLockdown() then return false end
        db.defaultBind = db.defaultBind or {}
        local set = GetCurrentBindingSet()
        local setKey = "account"
        if set == (CHARACTER_BINDINGS or 2) then
            setKey = (UnitName("player") or "?") .. "-" .. (GetRealmName and GetRealmName() or "")
        end
        if db.defaultBind[setKey] then return true end
        db.defaultBind[setKey] = true
        if GetBindingKey(ACTION) then return true end      -- player already bound it
        local current = GetBindingAction(DEFAULT_KEY)
        -- Only take Shift+J if it is free or still on Blizzard's journal binding
        if current == nil or current == "" or current == "TOGGLEENCOUNTERJOURNAL" then
            if SetBinding(DEFAULT_KEY, ACTION) then
                SaveBindings(set)
            end
        end
        return true
    end
    if not ApplyDefaultBinding() then
        local waiter = CreateFrame("Frame")
        waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
        waiter:SetScript("OnEvent", function(self)
            if ApplyDefaultBinding() then self:UnregisterAllEvents() end
        end)
    end

    -- Key binding labels (Bindings.xml)
    BINDING_HEADER_DUNGEONSMART = "DungeonSmart"
    BINDING_NAME_DUNGEONSMART_TOGGLE = L.BIND_TOGGLE
    BINDING_NAME_DUNGEONSMART_TOGGLE_RAIDS = L.BIND_TOGGLE_RAIDS

    -- Slash commands
    SLASH_DUNGEONSMART1 = "/dj"
    SLASH_DUNGEONSMART2 = "/dsmart"
    SLASH_DUNGEONSMART3 = "/dungeonsmart"
    SLASH_DUNGEONSMART4 = "/ds"
    SlashCmdList.DUNGEONSMART = function(msg)
        msg = (msg or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
        if msg == "raid" or msg == "raids" then
            EJ:Open("raid")
        elseif msg == "minimap" then
            local show = db.minimap.hide and true or false
            EJ:SetMinimapButtonShown(show)
            print("|cffffd200DungeonSmart:|r " .. (show and L.MINIMAP_SHOWN or L.MINIMAP_HIDDEN))
        elseif msg == "help" or msg == "?" then
            local c = "|cffffd200"
            print(c .. L.HELP_HEADER .. "|r")
            print(c .. "/ds|r - " .. L.HELP_TOGGLE)
            print(c .. "/ds " .. L.HELP_ARG .. "|r - " .. L.HELP_OPEN)
            print(c .. "/ds raid|r - " .. L.HELP_RAID)
            print(c .. "/ds minimap|r - " .. L.HELP_MINIMAP)
            print(c .. "/ds reset|r - " .. L.HELP_RESET)
            print(c .. "/ds help|r - " .. L.HELP_HELP)
        elseif msg == "reset" then
            db.pos = nil
            f:ClearAllPoints(); f:SetPoint("CENTER")
        elseif msg ~= "" then
            -- Open straight to a dungeon by (partial) name
            for _, inst in pairs(EJ.instances) do
                if inst.name:lower():find(msg, 1, true) or IName(inst):lower():find(msg, 1, true) then
                    EJ:Open(inst.kind, inst.key)
                    return
                end
            end
            EJ:Toggle()
        else
            EJ:Toggle()
        end
    end

    -- Initial state
    state.kind = (EJ.installed.dungeon and #EJ.lists.dungeon > 0) and "dungeon" or "raid"
    LocalizeInstanceNames()
    UpdateBottomTabs()
    J.ShowHome()
end

-- Offer this copy's builder; the newest version wins at login.
tinsert(EJ.cores, { version = CORE_VERSION, build = Build, owner = addonName })

local boot = CreateFrame("Frame")
boot:RegisterEvent("PLAYER_LOGIN")
boot:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()
    if EJ.built then return end
    EJ.built = true
    table.sort(EJ.cores, function(a, b) return a.version > b.version end)
    xpcall(EJ.cores[1].build, geterrorhandler())
end)

-- Key binding handlers (referenced by Bindings.xml)
function DungeonSmart_ToggleBinding(kind)
    if EJ.Toggle then EJ:Toggle(kind) end
end
