--[[
    DungeonSmart - Core/Registry.lua

    Shared data registry for the DungeonSmart journal family. DungeonSmart
    ships the Core; data files (and any companion addons) register their
    instances through it, so everything shows in the same journal window.
    At login the newest Core version builds the window (see Core/Journal.lua).

    Public API (stable across versions):

      DungeonSmart:RegisterInstance(kind, data)
          kind = "dungeon" or "raid"
          data = {
              key, name, new, minLevel, maxLevel, zone, map, x, y, desc,
              preliminary, art = { "ArtFileKey", ... },
              bosses = {
                  { name, desc, npc, wing,
                    loot = { { "Item", quality, "icon", dropChance, isQuest, itemID }, ... },
                    abilities = { { name, icon, desc, roles = "tank,healer,dps" }, ... } },
              },
          }

      DungeonSmart:RegisterModule(kind, addonName)
          Marks a content type ("dungeon"/"raid") as installed so its bottom tab
          is enabled.

      DungeonSmart:Toggle(kind)   DungeonSmart:Open(kind, instanceKey, bossIndex)
          Available after login.
]]

local addonName = ...

DungeonSmart = DungeonSmart or {}
local EJ = DungeonSmart

EJ.instances = EJ.instances or {}               -- [key] = data
EJ.lists     = EJ.lists or { dungeon = {}, raid = {} }
EJ.installed = EJ.installed or {}               -- [kind] = addonName
EJ.cores     = EJ.cores or {}                   -- candidate UI builders

if not EJ.RegisterInstance then
    function EJ:RegisterModule(kind, owner)
        -- The raids used to ship as the separate DungeonSmart-Raids addon and are
        -- now built in. If an old copy is still enabled, ignore its raid data so
        -- the built-in (newer) raids are kept.
        if kind == "raid" and owner == "DungeonSmart-Raids" and self.installed.raid == "DungeonSmart" then
            self.oldRaidsAddon = true
            return
        end
        self.installed[kind] = owner or true
    end

    function EJ:RegisterInstance(kind, data)
        if type(data) ~= "table" or not data.key or not data.name then return end
        kind = (kind == "raid") and "raid" or "dungeon"
        if kind == "raid" and self.oldRaidsAddon then return end
        data.kind = kind
        data.bosses = data.bosses or {}
        for index, boss in ipairs(data.bosses) do
            boss.index = index
            boss.instance = data
        end

        local list = self.lists[kind]
        if self.instances[data.key] then
            -- Replace an existing entry in place (newer data wins).
            for i, existing in ipairs(list) do
                if existing.key == data.key then
                    list[i] = data
                    break
                end
            end
        else
            list[#list + 1] = data
        end
        self.instances[data.key] = data
        self.installed[kind] = self.installed[kind] or true

        if self.OnDataChanged then
            self:OnDataChanged(kind)
        end
    end
end
