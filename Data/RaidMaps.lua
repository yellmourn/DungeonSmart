--[[
    DungeonSmart - Data/RaidMaps.lua
    Raid maps for the "Show Map" button. Images are the game client's own
    world map art (1002 x 668 in a 1024 x 1024 texture).
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.maps = EJ.maps or {}

local DIR = "Interface\\AddOns\\DungeonSmart\\Art\\Maps\\"
local function one(file, name, uiMap)
    return { floors = { { file = DIR .. file, name = name, uiMap = uiMap, r = 1002 / 1024, b = 668 / 1024 } } }
end

EJ.maps.HyjalSummit = one("HyjalSummit", "Mount Hyjal")
EJ.maps.OnyxiasLair = one("OnyxiasLair", "Onyxia's Lair", 248)
