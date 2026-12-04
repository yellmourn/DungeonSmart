--[[
    DungeonSmart - Data/Maps.lua
    Dungeon maps for the dungeon page's "Show Map" button, keyed by instance key.

    The map images are taken from the ForeverDungeonJournal addon by Exehn
    (Media\Maps and Media\*Map.tga in that addon). They are 3:2 pictures in the
    top-left of a 1024x1024 texture:
      classic maps (.blp)  1002 x 668, title banners already patched
      Forever maps (.tga)  1024 x 683

    Each floor: file (under Art\Maps), name (shown in the level dropdown,
    like retail's world map), uiMap (the game's map ID for that level, used
    to open on the level the player is standing on; optional).

    Floors with no file use the game client's own map art for that uiMap
    (C_Map art layers, the same tiles the world map draws). They only show
    when this client has that art; otherwise the map button keeps Show Map Pin.
    (No dungeon uses this at the moment; it is kept for maps added later.)
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.maps = EJ.maps or {}

local DIR = "Interface\\AddOns\\DungeonSmart\\Art\\Maps\\"
local CLASSIC = { r = 1002 / 1024, b = 668 / 1024 }
local FOREVER = { r = 1, b = 683 / 1024 }

local function floors(kind, list)
    local out = {}
    for i, f in ipairs(list) do
        out[i] = { file = DIR .. f[1], name = f[2], uiMap = f[3], r = kind.r, b = kind.b }
    end
    return { floors = out }
end

-- Levels drawn from the game client's own map art: { uiMap, name }
local function client(list)
    local out = {}
    for i, f in ipairs(list) do out[i] = { uiMap = f[1], name = f[2] } end
    return { floors = out }
end

local M = EJ.maps

-- Classic dungeons
M.RagefireChasm   = floors(CLASSIC, { { "Ragefire1", "Ragefire Chasm", 213 } })
M.WailingCaverns  = floors(CLASSIC, { { "WailingCaverns", "Wailing Caverns", 279 } })  -- full pre-4.1 cave
M.Deadmines       = floors(CLASSIC, {
    { "TheDeadmines1", "The Deadmines", 291 },
    { "TheDeadmines2", "Ironclad Cove", 292 },
})
M.ShadowfangKeep  = floors(CLASSIC, {
    { "ShadowfangKeep1", "The Courtyard", 310 },
    { "ShadowfangKeep7", "The Wall Walk", 316 },
    { "ShadowfangKeep6", "Arugal's Chamber", 315 },
})
M.BlackfathomDeeps = floors(CLASSIC, {
    { "BlackFathomDeeps1", "The Pool of Ask'ar", 221 },
    { "BlackFathomDeeps2", "Moonshrine Sanctum", 222 },
    { "BlackFathomDeeps3", "The Forgotten Pool", 223 },
})
M.TheStockade     = floors(CLASSIC, { { "TheStockade1", "The Stockade", 225 } })
M.RazorfenKraul   = floors(CLASSIC, { { "RazorfenKraul1", "Razorfen Kraul", 301 } })
M.Gnomeregan      = floors(CLASSIC, {
    { "Gnomeregan1", "The Hall of Gears", 226 },
    { "Gnomeregan2", "The Dormitory", 227 },
    { "Gnomeregan3", "Launch Bay", 228 },
    { "Gnomeregan4", "Tinkers' Court", 229 },
})
M.ScarletMonasteryGraveyard = floors(CLASSIC, { { "ScarletMonastery1", "Graveyard", 302 } })
M.ScarletMonasteryLibrary   = floors(CLASSIC, { { "ScarletMonastery2", "Library", 303 } })
M.ScarletMonasteryArmory    = floors(CLASSIC, { { "ScarletMonastery3", "Armory", 304 } })
M.ScarletMonasteryCathedral = floors(CLASSIC, { { "ScarletMonastery4", "Cathedral", 305 } })
M.RazorfenDowns   = floors(CLASSIC, { { "RazorfenDowns1", "Razorfen Downs", 300 } })
M.Uldaman         = floors(CLASSIC, {
    { "Uldaman1", "Hall of the Keepers", 230 },
    { "Uldaman2", "Khaz'Goroth's Seat", 231 },
})
M.ZulFarrak       = floors(FOREVER, { { "ZulFarrak", "Zul'Farrak", 219 } })
M.Maraudon        = floors(CLASSIC, {
    { "Maraudon1", "Caverns of Maraudon", 280 },
    { "Maraudon2", "Zaetar's Grave", 281 },
})
M.SunkenTemple    = floors(CLASSIC, { { "TheTempleOfAtalHakkar1", "The Temple of Atal'Hakkar", 220 } })
M.BlackrockDepths = floors(CLASSIC, {
    { "BlackrockDepths1", "Detention Block", 242 },
    { "BlackrockDepths2", "Shadowforge City", 243 },
})
M.DireMaulNorth   = floors(CLASSIC, { { "DireMaul1", "Gordok Commons", 235 } })
M.DireMaulWest    = floors(CLASSIC, {
    { "DireMaul2", "Capital Gardens", 236 },
    { "DireMaul3", "Court of the Highborne", 237 },
    { "DireMaul4", "Prison of Immol'thar", 238 },
})
M.DireMaulEast    = floors(CLASSIC, {
    { "DireMaul6", "The Shrine of Eldretharr", 240 },
    { "DireMaul5", "Warpwood Quarter", 239 },
})
M.StratholmeMainGate        = floors(CLASSIC, { { "Stratholme1", "Stratholme", 317 } })
M.StratholmeServiceEntrance = floors(CLASSIC, { { "Stratholme2", "Stratholme", 318 } })

-- Blizzard's own dungeon maps
M.Scholomance = floors(CLASSIC, {
    { "Scholomance", "The Reliquary", 306 },
    { "Scholomance1", "Chamber of Summoning", 307 },
    { "Scholomance2", "The Upper Study", 308 },
    { "Scholomance3", "Headmaster's Study", 309 },
})
M.LowerBlackrockSpire = floors(CLASSIC, {
    { "LowerBlackrockSpire", "Tazz'Alor", 250 },
    { "LowerBlackrockSpire1", "Skitterweb Tunnels", 251 },
    { "LowerBlackrockSpire2", "Hordemar City", 252 },
    { "LowerBlackrockSpire3", "Hall of Blackhand", 253 },
    { "LowerBlackrockSpire4", "Halycon's Lair", 254 },
    { "LowerBlackrockSpire5", "Chamber of Battle", 255 },
})
M.UpperBlackrockSpire = floors(CLASSIC, {
    { "UpperBlackrockSpire", "Dragonspire Hall" },
    { "UpperBlackrockSpire1", "The Rookery" },
    { "UpperBlackrockSpire2", "Blackrock Stadium" },
})

-- New in WoW: Forever
M.HallofThanes      = floors(FOREVER, { { "HallofThanes", "The Hall of Thanes" } })
M.RuinsofLordaeron  = floors(FOREVER, { { "RuinsofLordaeron", "Ruins of Lordaeron" } })
M.ExcavationSite    = floors(FOREVER, { { "ExcavationSite", "Excavation Site: Wetlands" } })
M.CityofDalaran     = floors(FOREVER, {
    { "CityofDalaran1", "The Underbelly" },
    { "CityofDalaran2", "Dalaran" },
})
M.TheDrownedCity    = floors(FOREVER, { { "TheDrownedCity", "The Drowned City" } })
M.KroldokStronghold = floors(FOREVER, { { "KroldokStronghold", "Krol'dok Stronghold" } })
M.AlcazPrison       = floors(FOREVER, { { "AlcazPrison", "Alcaz Prison" } })
M.ShapersTerrace    = floors(FOREVER, { { "ShapersTerrace", "The Shaper's Terrace" } })
