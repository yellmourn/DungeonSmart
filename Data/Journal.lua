--[[
    DungeonSmart - Data/Journal.lua
    Boss Overview (summary and Tanks / Healers / Damage Dealers tips) and, where Blizzard
    has one, the Retail Dungeon Journal's own section tree for the encounter (stages,
    creatures and abilities, with their role and mechanic icons).

    overview = summary text; roles = { tank = {..}, healer = {..}, dps = {..} }
    stages   = { {title, text, depth}, ... }   -- phases, shown on the Overview tab
    sections = { {kind, title, text, depth, iconFlags, spellID, icon, displayID}, ... }
               kind 0 = header/stage, 1 = creature, 2 = ability
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.journal = EJ.journal or {}
local J = EJ.journal

J.RagefireChasm = J.RagefireChasm or {}
J.RagefireChasm["Oggleflint"] = {
    overview = "Oggleflint is a troglodyte brute who fights in melee and cleaves everything in front of him.",
    roles = {
        tank = { "Face Oggleflint away from the group so only you are hit by |cFF2959D3|Hspell:5532|h[Cleave]|h|r." },
        healer = { "Damage is light and focused on the tank; keep the tank topped up." },
        dps = { "Stay behind Oggleflint to avoid |cFF2959D3|Hspell:5532|h[Cleave]|h|r." },
    },
    overviewTree = {
        { 1, "Oggleflint", "Face Oggleflint away from the group so only you are hit by |cFF2959D3|Hspell:5532|h[Cleave]|h|r. Damage is light and focused on the tank; keep the tank topped up. Stay behind Oggleflint to avoid |cFF2959D3|Hspell:5532|h[Cleave]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "Oggleflint inflicts normal damage plus 10 to a player and their nearest ally.", 1, 0, 5532, "ability_warrior_cleave", nil },
    },
}
J.RagefireChasm["Taragaman the Hungerer"] = {
    overview = "Taragaman fights in melee, launching his target with |cFF2959D3|Hspell:10966|h[Uppercut]|h|r and scorching everyone near him with |cFF2959D3|Hspell:8349|h[Fire Nova]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:10966|h[Uppercut]|h|r does not knock you into the lava or extra enemies." },
        healer = { "|cFF2959D3|Hspell:8349|h[Fire Nova]|h|r hits everyone in melee range; be ready to heal the group after each one." },
        dps = { "Ranged attackers should stay out of |cFF2959D3|Hspell:8349|h[Fire Nova]|h|r range." },
    },
    overviewTree = {
        { 1, "Taragaman the Hungerer", "Fight with your back to a wall so |cFF2959D3|Hspell:10966|h[Uppercut]|h|r does not knock you into the lava or extra enemies. |cFF2959D3|Hspell:8349|h[Fire Nova]|h|r hits everyone in melee range; be ready to heal the group after each one. Ranged attackers should stay out of |cFF2959D3|Hspell:8349|h[Fire Nova]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Uppercut", "Taragaman the Hungerer inflicts normal damage plus 50 to a player, knocking them back.", 1, 0, 10966, "inv_gauntlets_05", nil },
        { 2, "Fire Nova", "", 1, 0, 8349, "spell_fire_sealoffire", nil },
    },
}
J.RagefireChasm["Jergosh the Invoker"] = {
    overview = "Jergosh is a caster who weakens melee with |cFF2959D3|Hspell:702|h[Curse of Weakness]|h|r and burns a target with |cFF2959D3|Hspell:348|h[Immolate]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:702|h[Curse of Weakness]|h|r lowers your damage; ask for it to be removed if you are struggling to hold threat." },
        healer = { "Dispel |cFF2959D3|Hspell:348|h[Immolate]|h|r and remove |cFF2959D3|Hspell:702|h[Curse of Weakness]|h|r when you can." },
        dps = { "Interrupt Jergosh's casts to keep |cFF2959D3|Hspell:348|h[Immolate]|h|r off the group." },
    },
    overviewTree = {
        { 1, "Jergosh the Invoker", "|cFF2959D3|Hspell:702|h[Curse of Weakness]|h|r lowers your damage; ask for it to be removed if you are struggling to hold threat. Dispel |cFF2959D3|Hspell:348|h[Immolate]|h|r and remove |cFF2959D3|Hspell:702|h[Curse of Weakness]|h|r when you can. Interrupt Jergosh's casts to keep |cFF2959D3|Hspell:348|h[Immolate]|h|r off the group.", 0, 0, nil, nil, nil },
        { 2, "Immolate", "Jergosh the Invoker burns the player for 11 Fire damage and then an additional 15 Fire damage over 15 sec.", 1, 0, 348, "spell_fire_immolation", nil },
        { 2, "Curse of Weakness", "Physical damage caused by the target is reduced by 4 for 2 min. Only one Curse per Warlock can be active on any one target.", 1, 0, 702, "spell_shadow_curseofmannoroth", nil },
    },
}
J.RagefireChasm["Bazzalan"] = {
    overview = "Bazzalan is a satyr rogue who strikes quickly and applies |cFF2959D3|Hspell:744|h[Poison]|h|r to his target.",
    roles = {
        tank = { "Expect steady melee damage from |cFF2959D3|Hspell:14873|h[Sinister Strike]|h|r; use cooldowns early if needed." },
        healer = { "Cure |cFF2959D3|Hspell:744|h[Poison]|h|r on the tank to reduce the damage over time." },
        dps = { "Bazzalan has little health; burn him down quickly." },
    },
    overviewTree = {
        { 1, "Bazzalan", "Expect steady melee damage from |cFF2959D3|Hspell:14873|h[Sinister Strike]|h|r; use cooldowns early if needed. Cure |cFF2959D3|Hspell:744|h[Poison]|h|r on the tank to reduce the damage over time. Bazzalan has little health; burn him down quickly.", 0, 0, nil, nil, nil },
        { 2, "Sinister Strike", "Bazzalan inflicts normal damage plus 1 to a player.", 1, 0, 14873, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Poison", "Bazzalan inflicts Nature damage to a player every 3 sec. for 30 sec.", 1, 0, 744, "spell_nature_corrosivebreath", nil },
    },
}

J.HallofThanes = J.HallofThanes or {}
J.HallofThanes["Faldrim Anvilmar"] = {
    overview = "Faldrim curses his foes with |cFF2959D3|Hspell:1292602|h[Anvilmar's Curse]|h|r and strikes casters from range with |cFF2959D3|Hspell:13860|h[Mind Blast]|h|r.",
    roles = {
        tank = { "Keep Faldrim facing away from the group and hold his attention through |cFF2959D3|Hspell:13860|h[Mind Blast]|h|r threat." },
        healer = { "Remove |cFF2959D3|Hspell:1292602|h[Anvilmar's Curse]|h|r quickly from anyone it lands on." },
        dps = { "Interrupt |cFF2959D3|Hspell:13860|h[Mind Blast]|h|r whenever possible." },
    },
    overviewTree = {
        { 1, "Faldrim Anvilmar", "Keep Faldrim facing away from the group and hold his attention through |cFF2959D3|Hspell:13860|h[Mind Blast]|h|r threat. Remove |cFF2959D3|Hspell:1292602|h[Anvilmar's Curse]|h|r quickly from anyone it lands on. Interrupt |cFF2959D3|Hspell:13860|h[Mind Blast]|h|r whenever possible.", 0, 0, nil, nil, nil },
        { 2, "Anvilmar's Curse", "Anvilmar causes the player's skin to become like stone, reducing attack speed and casting speed by 20% but also making them immune to Poison and Bleed effects for 10 min.", 1, 0, 1292602, "achievement_bg_killingblow_startingrock", nil },
        { 2, "Mind Blast", "Faldrim Anvilmar inflicts Shadow damage to a player, but causes a high amount of threat.", 1, 0, 13860, "spell_shadow_unholyfrenzy", nil },
    },
}
J.HallofThanes["Magmatus"] = {
    overview = "Magmatus is a creature of living flame that burns players with |cFF2959D3|Hspell:1293228|h[Combust]|h|r and erupts in |cFF2959D3|Hspell:11970|h[Fire Nova]|h|r.",
    roles = {
        tank = { "Move Magmatus away from players affected by |cFF2959D3|Hspell:1293228|h[Combust]|h|r." },
        healer = { "|cFF2959D3|Hspell:11970|h[Fire Nova]|h|r damages everyone nearby; heal through each pulse." },
        dps = { "Ranged attackers should stay out of |cFF2959D3|Hspell:11970|h[Fire Nova]|h|r range; melee should step out when it is cast." },
    },
    overviewTree = {
        { 1, "Magmatus", "Move Magmatus away from players affected by |cFF2959D3|Hspell:1293228|h[Combust]|h|r. |cFF2959D3|Hspell:11970|h[Fire Nova]|h|r damages everyone nearby; heal through each pulse. Ranged attackers should stay out of |cFF2959D3|Hspell:11970|h[Fire Nova]|h|r range; melee should step out when it is cast.", 0, 0, nil, nil, nil },
        { 2, "Combust", "Magmatus ignites the target, inflicting 20 Fire damage and additional Fire damage every 2 sec for 12 sec.", 1, 0, 1293228, "spell_fire_incinerate", nil },
        { 2, "Fire Nova", "Magmatus inflicts Fire damage to nearby players.", 1, 0, 11970, "spell_fire_sealoffire", nil },
    },
}
J.HallofThanes["Plunder"] = {
    overview = "Plunder hits hard and uses |cFF2959D3|Hspell:11130|h[Knock Away]|h|r to throw his target backwards.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:11130|h[Knock Away]|h|r does not throw you far." },
        healer = { "Keep the tank healed; |cFF2959D3|Hspell:11130|h[Knock Away]|h|r can briefly take them out of range." },
        dps = { "Be ready to pick up Plunder briefly if the tank is knocked away." },
    },
    overviewTree = {
        { 1, "Plunder", "Fight with your back to a wall so |cFF2959D3|Hspell:11130|h[Knock Away]|h|r does not throw you far. Keep the tank healed; |cFF2959D3|Hspell:11130|h[Knock Away]|h|r can briefly take them out of range. Be ready to pick up Plunder briefly if the tank is knocked away.", 0, 0, nil, nil, nil },
        { 2, "Knock Away", "Plunder inflicts normal damage plus 30 to nearby players and knocks them back.", 1, 0, 11130, "inv_gauntlets_05", nil },
    },
}
J.HallofThanes["Durgen Dirgehammer"] = {
    overview = "Durgen bleeds his target with |cFF2959D3|Hspell:11977|h[Rend]|h|r and scatters the group with |cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r can make Durgen run loose; taunt him back quickly when it ends." },
        healer = { "Heal through |cFF2959D3|Hspell:11977|h[Rend]|h|r on the tank, and use fear-breaking effects on |cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r." },
        dps = { "Spread out so |cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r does not send everyone into extra enemies." },
    },
    overviewTree = {
        { 1, "Durgen Dirgehammer", "|cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r can make Durgen run loose; taunt him back quickly when it ends. Heal through |cFF2959D3|Hspell:11977|h[Rend]|h|r on the tank, and use fear-breaking effects on |cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r. Spread out so |cFF2959D3|Hspell:19134|h[Intimidating Shout]|h|r does not send everyone into extra enemies.", 0, 0, nil, nil, nil },
        { 2, "Rend", "Durgen Dirgehammer inflicts Physical damage to a player every 3 sec. for 15 sec.", 1, 0, 11977, "ability_gouge", nil },
        { 2, "Intimidating Shout", "Durgen Dirgehammer shouts at a player, paralyzing it with terror for 8 sec. and causing all other nearby players to flee in fear.", 1, 0, 19134, "ability_golemthunderclap", nil },
    },
}

J.RuinsofLordaeron = J.RuinsofLordaeron or {}
J.RuinsofLordaeron["Witherfang"] = {
    overview = "Witherfang drains health from its target with |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:3358|h[Leech Poison]|h|r heals Witherfang as it hurts you; ask for it to be cured." },
        healer = { "Cure |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r from the tank to stop Witherfang from healing itself." },
        dps = { "Focus Witherfang down quickly while its poison is removed." },
    },
    overviewTree = {
        { 1, "Witherfang", "|cFF2959D3|Hspell:3358|h[Leech Poison]|h|r heals Witherfang as it hurts you; ask for it to be cured. Cure |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r from the tank to stop Witherfang from healing itself. Focus Witherfang down quickly while its poison is removed.", 0, 0, nil, nil, nil },
        { 2, "Leech Poison", "Witherfang drains 15 health from a player every 5 sec. over 40 sec., transferring it to himself.", 1, 0, 3358, "spell_nature_nullifypoison", nil },
    },
}
J.RuinsofLordaeron["The Abandoned"] = {
    overview = "The Abandoned slows players with frost, roots them with |cFF2959D3|Hspell:1220855|h[Frost Nova]|h|r and drains their life with |cFF2959D3|Hspell:1266011|h[Life Drain]|h|r.",
    roles = {
        tank = { "Move out of |cFF2959D3|Hspell:1220855|h[Frost Nova]|h|r range before it is cast if you can, then pull The Abandoned back to the group." },
        healer = { "Dispel |cFF2959D3|Hspell:6136|h[Chilled]|h|r and |cFF2959D3|Hspell:1266011|h[Life Drain]|h|r to keep the group mobile and healthy." },
        dps = { "Interrupt |cFF2959D3|Hspell:1266011|h[Life Drain]|h|r to stop The Abandoned from healing itself." },
    },
    overviewTree = {
        { 1, "The Abandoned", "Move out of |cFF2959D3|Hspell:1220855|h[Frost Nova]|h|r range before it is cast if you can, then pull The Abandoned back to the group. Dispel |cFF2959D3|Hspell:6136|h[Chilled]|h|r and |cFF2959D3|Hspell:1266011|h[Life Drain]|h|r to keep the group mobile and healthy. Interrupt |cFF2959D3|Hspell:1266011|h[Life Drain]|h|r to stop The Abandoned from healing itself.", 0, 0, nil, nil, nil },
        { 2, "Chilled", "Movement slowed by 30% and time between attacks increased by 25%.", 1, 0, 6136, "spell_frost_frostarmor02", nil },
        { 2, "Life Drain", "The Abandoned drains 50 health, transferring it to himself.", 1, 0, 1266011, "spell_shadow_lifedrain02", nil },
        { 2, "Frost Nova", "The Abandoned inflicts Frost damage to nearby players, immobilizing them for up to 8 sec.", 1, 0, 1220855, "spell_frost_frostnova", nil },
    },
}
J.RuinsofLordaeron["The Baron"] = {
    overview = "The Baron fights in melee and stuns his target with |cFF2959D3|Hspell:17307|h[Knockout]|h|r.",
    roles = {
        tank = { "Expect to be stunned by |cFF2959D3|Hspell:17307|h[Knockout]|h|r; use a defensive cooldown if the damage gets too high." },
        healer = { "Keep the tank healed through each |cFF2959D3|Hspell:17307|h[Knockout]|h|r." },
        dps = { "Hold your damage until the tank has built up enough threat." },
    },
    overviewTree = {
        { 1, "The Baron", "Expect to be stunned by |cFF2959D3|Hspell:17307|h[Knockout]|h|r; use a defensive cooldown if the damage gets too high. Keep the tank healed through each |cFF2959D3|Hspell:17307|h[Knockout]|h|r. Hold your damage until the tank has built up enough threat.", 0, 0, nil, nil, nil },
        { 2, "Knockout", "The Baron inflicts normal damage plus 300 to a player, knocking them back and stunning them for 6 sec.", 1, 0, 17307, "inv_gauntlets_05", nil },
    },
}
J.RuinsofLordaeron["Rath'mael"] = {
    overview = "Rath'mael calls down |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r on the group.",
    roles = {
        tank = { "Move Rath'mael out of each |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r." },
        healer = { "Move out of |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r and heal anyone caught in it." },
        dps = { "Step out of |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r immediately." },
    },
    overviewTree = {
        { 1, "Rath'mael", "Move Rath'mael out of each |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r. Move out of |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r and heal anyone caught in it. Step out of |cFF2959D3|Hspell:18399|h[Flamestrike]|h|r immediately.", 0, 0, nil, nil, nil },
        { 2, "Flamestrike", "Rath'mael calls down a pillar of flame, burning all players in a selected area and inflicting additional damage every 2 sec. for 8 sec.", 1, 0, 18399, "spell_fire_selfdestruct", nil },
    },
}
J.RuinsofLordaeron["Lordaeron Captain"] = {
    overview = "The Lordaeron Captain is a soldier who fights in melee.",
    roles = {
        tank = { "Hold the Captain's attention and face it away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Captain." },
    },
    overviewTree = {
        { 1, "Lordaeron Captain", "Hold the Captain's attention and face it away from the group. Focus healing on the tank. Attack from behind the Captain.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "", 1, 0, 5532, nil, nil },
        { 2, "Battle Stance", "", 1, 0, 7165, nil, nil },
        { 2, "Hamstring", "", 1, 0, 9080, nil, nil },
        { 2, "Apparition", "", 1, 0, 1266050, nil, nil },
    },
}
J.RuinsofLordaeron["Viktor the Vile"] = {
    overview = "Viktor drains health from his target with |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:3358|h[Leech Poison]|h|r heals Viktor as it damages you; ask for it to be cured." },
        healer = { "Cure |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r to stop Viktor from healing himself." },
        dps = { "Burn Viktor down quickly." },
    },
    overviewTree = {
        { 1, "Viktor the Vile", "|cFF2959D3|Hspell:3358|h[Leech Poison]|h|r heals Viktor as it damages you; ask for it to be cured. Cure |cFF2959D3|Hspell:3358|h[Leech Poison]|h|r to stop Viktor from healing himself. Burn Viktor down quickly.", 0, 0, nil, nil, nil },
        { 2, "Leech Poison", "Viktor the Vile drains 15 health from a player every 5 sec. over 40 sec., transferring it to himself.", 1, 0, 3358, "spell_nature_nullifypoison", nil },
    },
}
J.RuinsofLordaeron["Bjork"] = {
    overview = "Bjork shields himself with |cFF2959D3|Hspell:1301635|h[Anti-Magic Shield]|h|r, making him immune to spells for a short time.",
    roles = {
        tank = { "Hold Bjork's attention; physical attacks still work while |cFF2959D3|Hspell:1301635|h[Anti-Magic Shield]|h|r is up." },
        healer = { "Focus healing on the tank." },
        dps = { "Casters should stop casting at Bjork while |cFF2959D3|Hspell:1301635|h[Anti-Magic Shield]|h|r is up; physical attackers can keep going." },
    },
    overviewTree = {
        { 1, "Bjork", "Hold Bjork's attention; physical attacks still work while |cFF2959D3|Hspell:1301635|h[Anti-Magic Shield]|h|r is up. Focus healing on the tank. Casters should stop casting at Bjork while |cFF2959D3|Hspell:1301635|h[Anti-Magic Shield]|h|r is up; physical attackers can keep going.", 0, 0, nil, nil, nil },
        { 2, "Anti-Magic Shield", "Bjork creates an anti-magic shell around them granting magic immunity for 3 sec.", 1, 0, 1301635, "spell_shadow_antimagicshell", nil },
    },
}

J.Deadmines = J.Deadmines or {}
J.Deadmines["Rhahk'Zor"] = {
    overview = "Rhahk'Zor is an ogre foreman who pounds his target with |cFF2959D3|Hspell:6304|h[Rhahk'Zor Slam]|h|r and spins through the group with |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:6304|h[Rhahk'Zor Slam]|h|r hits hard; use a cooldown if your health drops low." },
        healer = { "Keep the tank topped up for |cFF2959D3|Hspell:6304|h[Rhahk'Zor Slam]|h|r and heal anyone caught in |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r." },
        dps = { "Melee should move away from Rhahk'Zor while he uses |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r." },
    },
    overviewTree = {
        { 1, "Rhahk'Zor", "|cFF2959D3|Hspell:6304|h[Rhahk'Zor Slam]|h|r hits hard; use a cooldown if your health drops low. Keep the tank topped up for |cFF2959D3|Hspell:6304|h[Rhahk'Zor Slam]|h|r and heal anyone caught in |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r. Melee should move away from Rhahk'Zor while he uses |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Rhahk'Zor Slam", "Rhahk'Zor savagely mauls his current target, inflicting 75 Physical damage and stunning them for 3 sec.", 1, 5, 6304, "inv_gauntlets_05", nil },
        { 2, "Whirlwind", "Rhahk'Zor enters a spinning rage, attacking nearby enemies in a whirlwind that lasts 6 sec. While he rages, Rhahk'Zor inflicts 22 Physical damage to nearby enemies and knocks them back every 1 sec.", 1, 32, nil, "ability_whirlwind", nil },
    },
    sections = {
        { 2, "Rhahk'Zor Slam", "Rhahk'Zor savagely mauls his current target, inflicting 75 Physical damage and stunning them for 3 sec.", 0, 5, 6304, "inv_gauntlets_05", nil },
        { 2, "Whirlwind", "Rhahk'Zor enters a spinning rage, attacking nearby enemies in a whirlwind that lasts 6 sec. While he rages, Rhahk'Zor inflicts 22 Physical damage to nearby enemies and knocks them back every 1 sec.", 0, 32, nil, "ability_whirlwind", nil },
    },
}
J.Deadmines["Miner Johnson (Rare)"] = {
    overview = "Miner Johnson weakens his target's armor with |cFF2959D3|Hspell:12097|h[Pierce Armor]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:12097|h[Pierce Armor]|h|r increases the damage you take; use cooldowns if needed." },
        healer = { "Expect higher damage on the tank while |cFF2959D3|Hspell:12097|h[Pierce Armor]|h|r is active." },
        dps = { "Johnson has little health; burn him down quickly." },
    },
    overviewTree = {
        { 1, "Miner Johnson (Rare)", "|cFF2959D3|Hspell:12097|h[Pierce Armor]|h|r increases the damage you take; use cooldowns if needed. Expect higher damage on the tank while |cFF2959D3|Hspell:12097|h[Pierce Armor]|h|r is active. Johnson has little health; burn him down quickly.", 0, 0, nil, nil, nil },
        { 2, "Pierce Armor", "Miner Johnson reduces a player's armor by 75% for 20 sec.", 1, 0, 12097, "spell_shadow_vampiricaura", nil },
    },
}
J.Deadmines["Sneed"] = {
    overview = "Sneed attacks from inside his Shredder. Once the Shredder is destroyed, Sneed jumps out and fights on foot.",
    roles = {
        tank = { "Face the Shredder away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r, and pick up Sneed as soon as he jumps out." },
        healer = { "Heal the target of |cFF2959D3|Hspell:3603|h[Distracting Pain]|h|r, and heal the tank through |cFF2959D3|Hspell:7399|h[Terrify]|h|r." },
        dps = { "Avoid standing in front of the Shredder; switch to Sneed when he climbs out." },
    },
    overviewTree = {
        { 1, "Sneed's Shredder", "Sneed rides a deadly lumber-slicing device.\n\nSneed starts the fight inside his Shredder. Face the Shredder away from the group so only the tank is hit by its Cleave.", 0, 0, nil, nil, 1269 },
        { 2, "Terrify", "Sneed terrifies an enemy, causing them to flee in fear for 4 sec.", 1, 1, 7399, "ability_physical_taunt", nil },
        { 2, "Distracting Pain", "Sneed shoots a painful razor at a target, inflicting Physical damage and decreasing their Haste by 35% for 15 sec.", 1, 0, 3603, "ability_racial_cannibalize", nil },
        { 2, "Cleave", "Sneed cuts a wide arc with his shredder, inflicting Physical damage to up to 3 targets in front of him.", 1, 0, nil, "ability_warrior_cleave", nil },
        { 1, "Sneed", "Once his shredder is destroyed, Sneed resorts to handling the situation himself.\n\nWhen the Shredder is destroyed, Sneed jumps out and fights on foot. Pick him up quickly; he Disarms his target.", 0, 0, nil, nil, 7125 },
        { 2, "Disarm", "Sneed disarms his target, forcing them to stop wielding their weapon for 6 sec.", 1, 0, 6713, "ability_warrior_disarm", nil },
    },
    stages = {
        { "Sneed's Shredder", "Sneed rides a deadly lumber-slicing device.", 0 },
        { "Sneed", "Once his shredder is destroyed, Sneed resorts to handling the situation himself.", 0 },
    },
    sections = {
        { 1, "Sneed's Shredder", "Sneed rides a deadly lumber-slicing device.", 0, 0, nil, nil, 1269 },
        { 2, "Terrify", "Sneed terrifies an enemy, causing them to flee in fear for 4 sec.", 1, 1, 7399, "ability_physical_taunt", nil },
        { 2, "Distracting Pain", "Sneed shoots a painful razor at a target, inflicting Physical damage and decreasing their Haste by 35% for 15 sec.", 1, 0, 3603, "ability_racial_cannibalize", nil },
        { 2, "Cleave", "Sneed cuts a wide arc with his shredder, inflicting Physical damage to up to 3 targets in front of him.", 1, 0, nil, "ability_warrior_cleave", nil },
        { 1, "Sneed", "Once his shredder is destroyed, Sneed resorts to handling the situation himself.", 0, 0, nil, nil, 7125 },
        { 2, "Disarm", "Sneed disarms his target, forcing them to stop wielding their weapon for 6 sec.", 1, 0, 6713, "ability_warrior_disarm", nil },
    },
}
J.Deadmines["Gilnid"] = {
    overview = "Gilnid throws |cFF2959D3|Hspell:5213|h[Molten Metal]|h|r and |cFF2959D3Melt Ore|r, and calls in Remote-Controlled Golems to attack the group.",
    roles = {
        tank = { "Pick up the Remote-Controlled Golems as they arrive." },
        healer = { "Dispel |cFF2959D3Melt Ore|r and heal through |cFF2959D3|Hspell:5213|h[Molten Metal]|h|r." },
        dps = { "Kill the Remote-Controlled Golems quickly, then return to Gilnid.", "Interrupt |cFF2959D3Melt Ore|r." },
    },
    overviewTree = {
        { 1, "Gilnid", "Pick up the Remote-Controlled Golems as they arrive. Dispel |cFF2959D3Melt Ore|r and heal through |cFF2959D3|Hspell:5213|h[Molten Metal]|h|r. Kill the Remote-Controlled Golems quickly, then return to Gilnid. Interrupt |cFF2959D3Melt Ore|r.", 0, 0, nil, nil, nil },
        { 2, "Molten Metal", "Gilnid hurls molten metal, inflicting 30 Fire damage every 3 sec to an enemy, increasing the time between their attacks by 54%, and slowing their movement by 50% for 15 sec.", 1, 4, 5213, "spell_fire_fireball", nil },
        { 2, "Melt Ore", "Gilnid covers nearby enemies in molten ore, inflicting 7 Fire damage every 1 sec and reducing their movement speed by 40% for 20 sec. This effect stacks.", 1, 192, nil, nil, nil },
        { 2, "Summon Remote-Controlled Golems", "Gilnid calls out 2 worker golems to attack a random target.", 1, 34, nil, nil, nil },
        { 1, "Remote-Controlled Golem", "This golem will randomly attack a target and ignores taunts.", 2, 34, nil, nil, 1159 },
    },
    sections = {
        { 2, "Molten Metal", "Gilnid hurls molten metal, inflicting 30 Fire damage every 3 sec to an enemy, increasing the time between their attacks by 54%, and slowing their movement by 50% for 15 sec.", 0, 4, 5213, "spell_fire_fireball", nil },
        { 2, "Melt Ore", "Gilnid covers nearby enemies in molten ore, inflicting 7 Fire damage every 1 sec and reducing their movement speed by 40% for 20 sec. This effect stacks.", 0, 192, nil, nil, nil },
        { 2, "Summon Remote-Controlled Golems", "Gilnid calls out 2 worker golems to attack a random target.", 0, 34, nil, nil, nil },
        { 1, "Remote-Controlled Golem", "This golem will randomly attack a target and ignores taunts.", 1, 34, nil, nil, 1159 },
    },
}
J.Deadmines["Mr. Smite"] = {
    overview = "Mr. Smite switches weapons as the fight goes on, stunning everyone at 70% and 35% health before getting angrier.",
    roles = {
        tank = { "Expect a stun at 70% and 35% health; Mr. Smite hits much harder with each new weapon." },
        healer = { "Keep the tank high before each weapon change, and interrupt or heal through |cFF2959D3Pistol Shot|r." },
        dps = { "Interrupt |cFF2959D3Pistol Shot|r.", "Save cooldowns for the final stage at 35% health." },
    },
    overviewTree = {
        { 1, "Mr. Smite", "Expect a stun at 70% and 35% health; Mr. Smite hits much harder with each new weapon. Keep the tank high before each weapon change, and interrupt or heal through |cFF2959D3Pistol Shot|r. Interrupt |cFF2959D3Pistol Shot|r. Save cooldowns for the final stage at 35% health.", 0, 0, nil, nil, nil },
        { 2, "Let's Duel", "Mr. Smite equips his Thief's Blade, ready to duel the intruders.", 1, 0, nil, nil, nil },
        { 2, "Nimble Reflexes", "When engaged in melee, Mr. Smite has a chance to increase his parry chance by 75% for 8 sec.", 2, 0, 6264, "ability_meleedamage", nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 2, 68, nil, nil, nil },
        { 2, "I'll Have to Improvise", "At 70% health Mr. Smite stomps, stunning all players. He then equips a reaver in each hand, increasing his damage done by 10% and granting him additional attacks.", 1, 1, nil, nil, nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 2, 68, nil, nil, nil },
        { 2, "Now I'm Angry", "At 35% health Mr. Smite stomps, stunning all players, and equips his mighty hammer, increasing his damage done by 50% but reducing his attack speed by 50%.", 1, 1, nil, nil, nil },
        { 2, "Smite Slam", "Mr. Smite brings down his hammer on his current target, inflicting 50 Physical damage and stunning the target for 3 sec.", 2, 5, 6435, "inv_gauntlets_05", nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 2, 68, nil, nil, nil },
    },
    sections = {
        { 2, "Let's Duel", "Mr. Smite equips his Thief's Blade, ready to duel the intruders.", 0, 0, nil, nil, nil },
        { 2, "Nimble Reflexes", "When engaged in melee, Mr. Smite has a chance to increase his parry chance by 75% for 8 sec.", 1, 0, 6264, "ability_meleedamage", nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 1, 68, nil, nil, nil },
        { 2, "I'll Have to Improvise", "At 70% health Mr. Smite stomps, stunning all players. He then equips a reaver in each hand, increasing his damage done by 10% and granting him additional attacks.", 0, 1, nil, nil, nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 1, 68, nil, nil, nil },
        { 2, "Now I'm Angry", "At 35% health Mr. Smite stomps, stunning all players, and equips his mighty hammer, increasing his damage done by 50% but reducing his attack speed by 50%.", 0, 1, nil, nil, nil },
        { 2, "Smite Slam", "Mr. Smite brings down his hammer on his current target, inflicting 50 Physical damage and stunning the target for 3 sec.", 1, 5, 6435, "inv_gauntlets_05", nil },
        { 2, "Pistol Shot", "Mr. Smite fires his pistol at a distant target, inflicting 17.5 Physical damage.", 1, 68, nil, nil, nil },
    },
}
J.Deadmines["Captain Greenskin"] = {
    overview = "Captain Greenskin cleaves the group and throws a |cFF2959D3|Hspell:5208|h[Poisoned Harpoon]|h|r at his foes.",
    roles = {
        tank = { "Face Greenskin away from the group so only you are hit by |cFF2959D3|Hspell:5532|h[Cleave]|h|r." },
        healer = { "Cure the poison from |cFF2959D3|Hspell:5208|h[Poisoned Harpoon]|h|r and heal its target." },
        dps = { "Interrupt |cFF2959D3|Hspell:5208|h[Poisoned Harpoon]|h|r and |cFF2959D3Pistol Shot|r.", "Stay behind Greenskin." },
    },
    overviewTree = {
        { 1, "Captain Greenskin", "Face Greenskin away from the group so only you are hit by |cFF2959D3|Hspell:5532|h[Cleave]|h|r. Cure the poison from |cFF2959D3|Hspell:5208|h[Poisoned Harpoon]|h|r and heal its target. Interrupt |cFF2959D3|Hspell:5208|h[Poisoned Harpoon]|h|r and |cFF2959D3Pistol Shot|r. Stay behind Greenskin.", 0, 0, nil, nil, nil },
        { 2, "Poisoned Harpoon", "Greenskin throws a poison-tipped harpoon at his target, inflicting 45 Nature damage and an additional 30 Nature damage every 0 sec for 1 min.", 1, 612, 5208, "ability_poisons", nil },
        { 2, "Cleave", "Greenskin inflicts Physical damage on up to 3 enemies in front of him.", 1, 0, 5532, "ability_warrior_cleave", nil },
        { 2, "Pistol Shot", "Greenskin fires his pistol at a distant target, inflicting 17.5 Physical damage.", 1, 68, nil, nil, nil },
    },
    sections = {
        { 2, "Poisoned Harpoon", "Greenskin throws a poison-tipped harpoon at his target, inflicting 45 Nature damage and an additional 30 Nature damage every 0 sec for 1 min.", 0, 612, 5208, "ability_poisons", nil },
        { 2, "Cleave", "Greenskin inflicts Physical damage on up to 3 enemies in front of him.", 0, 0, 5532, "ability_warrior_cleave", nil },
        { 2, "Pistol Shot", "Greenskin fires his pistol at a distant target, inflicting 17.5 Physical damage.", 0, 68, nil, nil, nil },
    },
}
J.Deadmines["Edwin VanCleef"] = {
    overview = "VanCleef |cFF2959D3Shadowstep|rs behind his foes and calls his allies to his side at 50% health.",
    roles = {
        tank = { "Pick up the Defias Blackguards when VanCleef calls for help at 50% health." },
        healer = { "Heal through |cFF2959D3|Hspell:15583|h[Rupture]|h|r and expect damage on random players when VanCleef uses |cFF2959D3Shadowstep|r." },
        dps = { "Kill the Blackguards quickly, then finish VanCleef." },
    },
    overviewTree = {
        { 1, "Edwin VanCleef", "Pick up the Defias Blackguards when VanCleef calls for help at 50% health. Heal through |cFF2959D3|Hspell:15583|h[Rupture]|h|r and expect damage on random players when VanCleef uses |cFF2959D3Shadowstep|r. Kill the Blackguards quickly, then finish VanCleef.", 0, 0, nil, nil, nil },
        { 2, "Rupture", "VanCleef stabs his target, inflicting 87.7 Physical damage every 2 sec for 10 sec.", 1, 8192, nil, "ability_rogue_rupture", nil },
        { 2, "Shadowstep", "VanCleef steps into the shadows, reappearing behind a random enemy and stabbing them in the back for 20  Physical damage. VanCleef fixates on his target for 2 sec.", 1, 4, nil, nil, nil },
        { 2, "VanCleef's Allies", "At 50% health, VanCleef calls for aid from nearby thugs in the shadows.", 1, 33, nil, nil, nil },
        { 1, "Defias Blackguard", "VanCleef's thugs gang up on any who oppose the Brotherhood.", 2, 34, nil, nil, 2314 },
        { 2, "Rupture", "The Blackguard stabs their target, inflicting 87.7 Physical damage every 2 sec for 10 sec.", 3, 8192, nil, "ability_rogue_rupture", nil },
    },
    sections = {
        { 2, "Rupture", "VanCleef stabs his target, inflicting 87.7 Physical damage every 2 sec for 10 sec.", 0, 8192, nil, "ability_rogue_rupture", nil },
        { 2, "Shadowstep", "VanCleef steps into the shadows, reappearing behind a random enemy and stabbing them in the back for 20  Physical damage. VanCleef fixates on his target for 2 sec.", 0, 4, nil, nil, nil },
        { 2, "VanCleef's Allies", "At 50% health, VanCleef calls for aid from nearby thugs in the shadows.", 0, 33, nil, nil, nil },
        { 1, "Defias Blackguard", "VanCleef's thugs gang up on any who oppose the Brotherhood.", 1, 34, nil, nil, 2314 },
        { 2, "Rupture", "The Blackguard stabs their target, inflicting 87.7 Physical damage every 2 sec for 10 sec.", 2, 8192, nil, "ability_rogue_rupture", nil },
    },
}
J.Deadmines["Cookie"] = {
    overview = "Cookie throws poison at his foes and drinks soup to restore his health.",
    roles = {
        tank = { "Hold Cookie's attention; he is not a heavy hitter." },
        healer = { "Cure poison from |cFF2959D3|Hspell:6306|h[Acid Splash]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:5174|h[Cookie's Cooking]|h|r or Cookie will heal himself to full health." },
    },
    overviewTree = {
        { 1, "Cookie", "Hold Cookie's attention; he is not a heavy hitter. Cure poison from |cFF2959D3|Hspell:6306|h[Acid Splash]|h|r. Interrupt |cFF2959D3|Hspell:5174|h[Cookie's Cooking]|h|r or Cookie will heal himself to full health.", 0, 0, nil, nil, nil },
        { 2, "Cookie's Cooking", "Cookie takes a sip of yesterday's soup, restoring 120% of his health.", 1, 66, 5174, "spell_holy_heal", nil },
        { 2, "Acid Splash", "Cookie tosses a bottle of poison at his target, inflicting 50 Nature damage every 5 sec for 30 sec.", 1, 516, 6306, "inv_drink_06", nil },
    },
    sections = {
        { 2, "Cookie's Cooking", "Cookie takes a sip of yesterday's soup, restoring 120% of his health.", 0, 66, 5174, "spell_holy_heal", nil },
        { 2, "Acid Splash", "Cookie tosses a bottle of poison at his target, inflicting 50 Nature damage every 5 sec for 30 sec.", 0, 516, 6306, "inv_drink_06", nil },
    },
}

J.WailingCaverns = J.WailingCaverns or {}
J.WailingCaverns["Lady Anacondra"] = {
    overview = "Lady Anacondra is a Fanglord druid who casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r, puts players to sleep with |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r and heals herself.",
    roles = {
        tank = { "Melee attackers are hurt by |cFF2959D3|Hspell:8148|h[Thorns Aura]|h|r; use cooldowns if needed." },
        healer = { "Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r from sleeping players." },
        dps = { "Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r and |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r.", "Ranged attackers avoid |cFF2959D3|Hspell:8148|h[Thorns Aura]|h|r." },
    },
    overviewTree = {
        { 1, "Lady Anacondra", "Melee attackers are hurt by |cFF2959D3|Hspell:8148|h[Thorns Aura]|h|r; use cooldowns if needed. Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r from sleeping players. Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r and |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r. Ranged attackers avoid |cFF2959D3|Hspell:8148|h[Thorns Aura]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Lady Anacondra hurls a bolt of lightning at her current target, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lady Anacondra puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 1, 192, nil, "spell_nature_sleep", nil },
        { 2, "Thorns Aura", "Lady Anacondra's thorns inflict Nature damage to any player that melee attack her.", 1, 0, 8148, "spell_nature_thorns", nil },
        { 2, "Healing Touch", "Lady Anacondra heals an ally.", 1, 64, 5187, "spell_nature_healingtouch", nil },
    },
    sections = {
        { 2, "Lightning Bolt", "Lady Anacondra hurls a bolt of lightning at her current target, inflicting Nature damage.", 0, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lady Anacondra puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 0, 192, nil, "spell_nature_sleep", nil },
        { 2, "Thorns Aura", "Lady Anacondra's thorns inflict Nature damage to any player that melee attack her.", 0, 0, 8148, "spell_nature_thorns", nil },
        { 2, "Healing Touch", "Lady Anacondra heals an ally.", 0, 64, 5187, "spell_nature_healingtouch", nil },
    },
}
J.WailingCaverns["Lord Cobrahn"] = {
    overview = "Lord Cobrahn fights as a druid until 45% health, then becomes a serpent and attacks in melee.",
    roles = {
        tank = { "Lord Cobrahn hits much harder in |cFF2959D3Serpent Form|r; save a cooldown for 45% health." },
        healer = { "Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r, and cure |cFF2959D3|Hspell:744|h[Poison]|h|r once Cobrahn takes |cFF2959D3Serpent Form|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:5188|h[Healing Touch]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r while he is in druid form." },
    },
    overviewTree = {
        { 1, "Lord Cobrahn", "Lord Cobrahn hits much harder in |cFF2959D3Serpent Form|r; save a cooldown for 45% health. Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r, and cure |cFF2959D3|Hspell:744|h[Poison]|h|r once Cobrahn takes |cFF2959D3Serpent Form|r. Interrupt |cFF2959D3|Hspell:5188|h[Healing Touch]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r while he is in druid form.", 0, 0, nil, nil, nil },
        { 0, "Lord Cobrahn: The Fanglord", "Lord Cobrahn engages his foes in his Night Elf form, testing their strength in battle.", 1, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Lord Cobrahn hurls a bolt of lightning at his current target, inflicting Nature damage.", 2, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Cobrahn puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 2, 192, 8040, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Cobrahn heals an ally.", 2, 64, 5188, "spell_nature_healingtouch", nil },
        { 0, "Lord Cobrahn: The Serpent", "When Lord Cobrahn reaches 45% remaining health, he transforms into a serpent.", 1, 0, nil, nil, nil },
        { 2, "Serpent Form", "Lord Cobrahn transforms into a serpent, increasing his melee damage by 50 but increasing the time between his attacks by 43%.", 2, 0, nil, nil, nil },
        { 2, "Poison", "Lord Cobrahn poisons a player, inflicting Nature damage every 3 seconds for 30 sec.", 2, 512, nil, "spell_nature_corrosivebreath", nil },
    },
    stages = {
        { "Lord Cobrahn: The Fanglord", "Lord Cobrahn engages his foes in his Night Elf form, testing their strength in battle.", 0 },
        { "Lord Cobrahn: The Serpent", "When Lord Cobrahn reaches 45% remaining health, he transforms into a serpent.", 0 },
    },
    sections = {
        { 0, "Lord Cobrahn: The Fanglord", "Lord Cobrahn engages his foes in his Night Elf form, testing their strength in battle.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Lord Cobrahn hurls a bolt of lightning at his current target, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Cobrahn puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 1, 192, 8040, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Cobrahn heals an ally.", 1, 64, 5188, "spell_nature_healingtouch", nil },
        { 0, "Lord Cobrahn: The Serpent", "When Lord Cobrahn reaches 45% remaining health, he transforms into a serpent.", 0, 0, nil, nil, nil },
        { 2, "Serpent Form", "Lord Cobrahn transforms into a serpent, increasing his melee damage by 50 but increasing the time between his attacks by 43%.", 1, 0, nil, nil, nil },
        { 2, "Poison", "Lord Cobrahn poisons a player, inflicting Nature damage every 3 seconds for 30 sec.", 1, 512, nil, "spell_nature_corrosivebreath", nil },
    },
}
J.WailingCaverns["Kresh"] = {
    overview = "Kresh is a giant turtle who weakens his target's armor with |cFF2959D3Crushing Bite|r.",
    roles = {
        tank = { "|cFF2959D3Crushing Bite|r reduces your armor; use cooldowns if the damage gets too high." },
        healer = { "Kresh is a simple fight; keep the tank healed." },
        dps = { "Attack from behind Kresh." },
    },
    overviewTree = {
        { 1, "Kresh", "|cFF2959D3Crushing Bite|r reduces your armor; use cooldowns if the damage gets too high. Kresh is a simple fight; keep the tank healed. Attack from behind Kresh.", 0, 0, nil, nil, nil },
        { 2, "Crushing Bite", "Kresh bites his current target, reducing their armor by 10% for 20 sec.", 1, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Crushing Bite", "Kresh bites his current target, reducing their armor by 10% for 20 sec.", 0, 0, nil, nil, nil },
    },
}
J.WailingCaverns["Lord Pythas"] = {
    overview = "Lord Pythas casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r, puts players to sleep with |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r and slows everyone near him with |cFF2959D3|Hspell:8147|h[Thunderclap]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:8147|h[Thunderclap]|h|r slows your attacks; use cooldowns if needed." },
        healer = { "Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r and |cFF2959D3|Hspell:8147|h[Thunderclap]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.", "Ranged attackers stay out of |cFF2959D3|Hspell:8147|h[Thunderclap]|h|r range." },
    },
    overviewTree = {
        { 1, "Lord Pythas", "|cFF2959D3|Hspell:8147|h[Thunderclap]|h|r slows your attacks; use cooldowns if needed. Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r and |cFF2959D3|Hspell:8147|h[Thunderclap]|h|r. Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:8147|h[Thunderclap]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Lord Pythas hurls a bolt of lightning at his current target, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Pythas puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 1, 192, nil, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Pythas heals an ally.", 1, 64, 5187, "spell_nature_healingtouch", nil },
        { 2, "Thunderclap", "Lord Pythas inflicts Nature damage to all players within 10 yards, increasing the time between their attacks by 43% and slowing their movement speed by 40% for 10 sec.", 1, 128, 8147, "spell_nature_thunderclap", nil },
    },
    sections = {
        { 2, "Lightning Bolt", "Lord Pythas hurls a bolt of lightning at his current target, inflicting Nature damage.", 0, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Pythas puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 0, 192, nil, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Pythas heals an ally.", 0, 64, 5187, "spell_nature_healingtouch", nil },
        { 2, "Thunderclap", "Lord Pythas inflicts Nature damage to all players within 10 yards, increasing the time between their attacks by 43% and slowing their movement speed by 40% for 10 sec.", 0, 128, 8147, "spell_nature_thunderclap", nil },
    },
}
J.WailingCaverns["Skum"] = {
    overview = "Skum is a thunder lizard who blasts the group with |cFF2959D3|Hspell:6254|h[Chained Bolt]|h|r.",
    roles = {
        tank = { "Keep Skum's attention; he tends to hit hard in melee." },
        healer = { "Players should stay spread out to limit |cFF2959D3|Hspell:6254|h[Chained Bolt]|h|r damage." },
        dps = { "Interrupt |cFF2959D3|Hspell:6254|h[Chained Bolt]|h|r and spread out." },
    },
    overviewTree = {
        { 1, "Skum", "Keep Skum's attention; he tends to hit hard in melee. Players should stay spread out to limit |cFF2959D3|Hspell:6254|h[Chained Bolt]|h|r damage. Interrupt |cFF2959D3|Hspell:6254|h[Chained Bolt]|h|r and spread out.", 0, 0, nil, nil, nil },
        { 2, "Chained Bolt", "Skum strikes a players with a lightning bolt that arcs to other nearby players, inflicting Nature damage. Chain bolt affects up to 3 yards.", 1, 64, 6254, "spell_nature_chainlightning", nil },
    },
    sections = {
        { 2, "Chained Bolt", "Skum strikes a players with a lightning bolt that arcs to other nearby players, inflicting Nature damage. Chain bolt affects up to 3 yards.", 0, 64, 6254, "spell_nature_chainlightning", nil },
    },
}
J.WailingCaverns["Lord Serpentis"] = {
    overview = "Lord Serpentis casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r, puts players to sleep with |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r and heals himself.",
    roles = {
        tank = { "Keep Serpentis in melee range so your group can interrupt him." },
        healer = { "Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r from sleeping players." },
        dps = { "Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r first, then |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Lord Serpentis", "Keep Serpentis in melee range so your group can interrupt him. Dispel |cFF2959D3|Hspell:8040|h[Druid's Slumber]|h|r from sleeping players. Interrupt |cFF2959D3|Hspell:5187|h[Healing Touch]|h|r first, then |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Lord Serpentis hurls a bolt of lightning at his current target, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Serpentis puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 1, 192, nil, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Serpentis heals an ally.", 1, 64, 5187, "spell_nature_healingtouch", nil },
    },
    sections = {
        { 2, "Lightning Bolt", "Lord Serpentis hurls a bolt of lightning at his current target, inflicting Nature damage.", 0, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Druid's Slumber", "Lord Serpentis puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 0, 192, nil, "spell_nature_sleep", nil },
        { 2, "Healing Touch", "Lord Serpentis heals an ally.", 0, 64, 5187, "spell_nature_healingtouch", nil },
    },
}
J.WailingCaverns["Verdan the Everliving"] = {
    overview = "Verdan the Everliving is an ancient who traps nearby players in |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r.",
    roles = {
        tank = { "Hold Verdan's attention; |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r will root you briefly." },
        healer = { "Stay out of |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r range and heal anyone caught." },
        dps = { "Ranged attackers should stay at range to avoid |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r." },
    },
    overviewTree = {
        { 1, "Verdan the Everliving", "Hold Verdan's attention; |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r will root you briefly. Stay out of |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r range and heal anyone caught. Ranged attackers should stay at range to avoid |cFF2959D3|Hspell:8142|h[Grasping Vines]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Grasping Vines", "Verdan the Everliving grasps all players within 10 yards in vines, inflicting Physical damage, knocking them down and immobilizing them for 10 sec.", 1, 0, 8142, "spell_nature_earthquake", nil },
    },
    sections = {
        { 2, "Grasping Vines", "Verdan the Everliving grasps all players within 10 yards in vines, inflicting Physical damage, knocking them down and immobilizing them for 10 sec.", 0, 0, 8142, "spell_nature_earthquake", nil },
    },
}
J.WailingCaverns["Mutanus the Devourer"] = {
    overview = "Mutanus puts players to sleep with |cFF2959D3|Hspell:7967|h[Naralex's Nightmare]|h|r, fears them with |cFF2959D3|Hspell:7399|h[Terrify]|h|r and hits everyone nearby with |cFF2959D3|Hspell:8150|h[Thundercrack]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:7399|h[Terrify]|h|r can make you lose control of Mutanus; taunt him back quickly." },
        healer = { "Dispel |cFF2959D3|Hspell:7967|h[Naralex's Nightmare]|h|r and |cFF2959D3|Hspell:7399|h[Terrify]|h|r when you can." },
        dps = { "Interrupt |cFF2959D3|Hspell:7967|h[Naralex's Nightmare]|h|r.", "Ranged attackers stay out of |cFF2959D3|Hspell:8150|h[Thundercrack]|h|r range." },
    },
    overviewTree = {
        { 1, "Mutanus the Devourer", "|cFF2959D3|Hspell:7399|h[Terrify]|h|r can make you lose control of Mutanus; taunt him back quickly. Dispel |cFF2959D3|Hspell:7967|h[Naralex's Nightmare]|h|r and |cFF2959D3|Hspell:7399|h[Terrify]|h|r when you can. Interrupt |cFF2959D3|Hspell:7967|h[Naralex's Nightmare]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:8150|h[Thundercrack]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Naralex's Nightmare", "Mutanus the Devourer puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 1, 192, 7967, "spell_nature_sleep", nil },
        { 2, "Terrify", "Mutanus the Devourer terrifies a player, causing them to flee in fear for 4 sec.", 1, 128, 7399, "ability_physical_taunt", nil },
        { 2, "Thundercrack", "Mutanus the Devourer inflicts Nature damage to all players within 10 yards, stunning them for 2.5 sec.", 1, 128, 8150, "spell_nature_thunderclap", nil },
    },
    sections = {
        { 2, "Naralex's Nightmare", "Mutanus the Devourer puts a player to sleep for 15 sec. Any hostile action will awaken the target.", 0, 192, 7967, "spell_nature_sleep", nil },
        { 2, "Terrify", "Mutanus the Devourer terrifies a player, causing them to flee in fear for 4 sec.", 0, 128, 7399, "ability_physical_taunt", nil },
        { 2, "Thundercrack", "Mutanus the Devourer inflicts Nature damage to all players within 10 yards, stunning them for 2.5 sec.", 0, 128, 8150, "spell_nature_thunderclap", nil },
    },
}

J.ShadowfangKeep = J.ShadowfangKeep or {}
J.ShadowfangKeep["Rethilgore"] = {
    overview = "Rethilgore drains the life of his target with |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r.",
    roles = {
        tank = { "Hold Rethilgore's attention; |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r heals him while it hurts you." },
        healer = { "Focus healing on the target of |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r when you can." },
    },
    overviewTree = {
        { 1, "Rethilgore", "Hold Rethilgore's attention; |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r heals him while it hurts you. Focus healing on the target of |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r. Interrupt |cFF2959D3|Hspell:7295|h[Soul Drain]|h|r when you can.", 0, 0, nil, nil, nil },
        { 2, "Soul Drain", "Rethilgore immobilizes a player for 10 sec. and drains 35 health, transferring it to himself.", 1, 0, 7295, "spell_shadow_lifedrain02", nil },
    },
}
J.ShadowfangKeep["Fel Steeds / Shadow Charger"] = {
    overview = "The Fel Steeds and Shadow Charger roam the courtyard and stomp on anyone near them with |cFF2959D3|Hspell:7139|h[Fel Stomp]|h|r.",
    roles = {
        tank = { "Gather the horses and face them away from the group." },
        healer = { "Heal through |cFF2959D3|Hspell:7139|h[Fel Stomp]|h|r damage on melee players." },
        dps = { "Kill the horses one at a time." },
    },
    overviewTree = {
        { 1, "Fel Steed", "The Fel Steeds patrol the courtyard and stomp everyone near them. Gather them and keep them facing away from the group.", 0, 0, nil, nil, 1951 },
        { 2, "Fel Stomp", "Fel Steed inflicts normal damage plus 20 to nearby players, stunning them for 3 sec. and increasing the Physical damage they take by 10.", 1, 0, 7139, "ability_warstomp", nil },
        { 1, "Shadow Charger", "The Shadow Charger fights alongside the Fel Steeds. Kill the horses one at a time.", 0, 0, nil, nil, 1952 },
    },
}
J.ShadowfangKeep["Razorclaw the Butcher"] = {
    overview = "Razorclaw drains the health of his target with |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r.",
    roles = {
        tank = { "Hold Razorclaw's attention; |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r heals him." },
        healer = { "Keep the target of |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r healed." },
        dps = { "Interrupt |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r to keep Razorclaw from healing." },
    },
    overviewTree = {
        { 1, "Razorclaw the Butcher", "Hold Razorclaw's attention; |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r heals him. Keep the target of |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r healed. Interrupt |cFF2959D3|Hspell:7485|h[Butcher Drain]|h|r to keep Razorclaw from healing.", 0, 0, nil, nil, nil },
        { 2, "Butcher Drain", "", 1, 0, 7485, "spell_shadow_siphonmana", nil },
    },
}
J.ShadowfangKeep["Baron Silverlaine"] = {
    overview = "Baron Silverlaine curses his foes with |cFF2959D3|Hspell:7068|h[Veil of Shadow]|h|r, reducing healing received.",
    roles = {
        tank = { "|cFF2959D3|Hspell:7068|h[Veil of Shadow]|h|r lowers the healing you receive; ask for it to be removed." },
        healer = { "Remove |cFF2959D3|Hspell:7068|h[Veil of Shadow]|h|r from the tank quickly." },
        dps = { "Silverlaine is fragile; burn him down quickly." },
    },
    overviewTree = {
        { 1, "Baron Silverlaine", "|cFF2959D3|Hspell:7068|h[Veil of Shadow]|h|r lowers the healing you receive; ask for it to be removed. Remove |cFF2959D3|Hspell:7068|h[Veil of Shadow]|h|r from the tank quickly. Silverlaine is fragile; burn him down quickly.", 0, 0, nil, nil, nil },
        { 2, "Veil of Shadow", "Baron Silverlaine reduces healing effects for a player by 75% for 15 sec.", 1, 0, 7068, "spell_shadow_gathershadows", nil },
    },
}
J.ShadowfangKeep["Commander Springvale"] = {
    overview = "Commander Springvale is a fallen paladin who stuns with |cFF2959D3|Hspell:5588|h[Hammer of Justice]|h|r and heals himself with |cFF2959D3|Hspell:1026|h[Holy Light]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:5588|h[Hammer of Justice]|h|r will stun you; keep threat high so Springvale stays on you." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:5588|h[Hammer of Justice]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:1026|h[Holy Light]|h|r to stop Springvale from healing himself." },
    },
    overviewTree = {
        { 1, "Commander Springvale", "|cFF2959D3|Hspell:5588|h[Hammer of Justice]|h|r will stun you; keep threat high so Springvale stays on you. Heal the tank through |cFF2959D3|Hspell:5588|h[Hammer of Justice]|h|r. Interrupt |cFF2959D3|Hspell:1026|h[Holy Light]|h|r to stop Springvale from healing himself.", 0, 0, nil, nil, nil },
        { 2, "Holy Light", "Commander Springvale heals a friendly target for 279 to 319.", 1, 0, 1026, "spell_holy_holybolt", nil },
        { 2, "Hammer of Justice", "Commander Springvale stuns the target for 4 sec.", 1, 0, 5588, "spell_holy_sealofmight", nil },
        { 2, "Screams of the Past", "Commander Springvale silences nearby players, preventing them from casting spells for 5 sec.", 1, 0, 7074, "spell_shadow_impphaseshift", nil },
    },
}
J.ShadowfangKeep["Odo the Blindwatcher"] = {
    overview = "Odo grows stronger as his packmates fall, using |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r. He also |cFF2959D3|Hspell:6713|h[Disarm]|h|rs his target.",
    roles = {
        tank = { "Expect Odo to hit harder after |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r; use cooldowns as needed." },
        healer = { "Heal through the extra damage when Odo enters |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r." },
        dps = { "Kill Odo quickly before |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r stacks up." },
    },
    overviewTree = {
        { 1, "Odo the Blindwatcher", "Expect Odo to hit harder after |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r; use cooldowns as needed. Heal through the extra damage when Odo enters |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r. Kill Odo quickly before |cFF2959D3|Hspell:7481|h[Howling Rage]|h|r stacks up.", 0, 0, nil, nil, nil },
        { 2, "Howling Rage", "", 1, 0, 7481, "ability_bullrush", nil },
        { 2, "Disarm", "Odo the Blindwatcher disarms a player, forcing them to stop wielding its weapon for 6 sec.", 1, 0, 6713, "ability_warrior_disarm", nil },
        { 2, "Diving Sweep", "Odo the Blindwatcher inflicts normal damage plus 30 to a player and their nearest allies, affecting up to 3 targets.", 1, 0, 7145, "ability_warrior_cleave", nil },
    },
}
J.ShadowfangKeep["Fenrus the Devourer"] = {
    overview = "Fenrus poisons his target with |cFF2959D3|Hspell:7125|h[Toxic Saliva]|h|r.",
    roles = {
        tank = { "Hold Fenrus and face him away from the group." },
        healer = { "Cure |cFF2959D3|Hspell:7125|h[Toxic Saliva]|h|r from the tank." },
        dps = { "Attack from behind Fenrus." },
    },
    overviewTree = {
        { 1, "Fenrus the Devourer", "Hold Fenrus and face him away from the group. Cure |cFF2959D3|Hspell:7125|h[Toxic Saliva]|h|r from the tank. Attack from behind Fenrus.", 0, 0, nil, nil, nil },
        { 2, "Toxic Saliva", "Fenrus the Devourer inflicts 17 Nature damage to a player every 6 sec. Also drains 20 mana every 6 sec., transferring it to himself. Lasts 2 min.", 1, 0, 7125, "spell_nature_corrosivebreath", nil },
    },
}
J.ShadowfangKeep["Wolf Master Nandos"] = {
    overview = "Wolf Master Nandos calls worgs to fight for him throughout the battle.",
    roles = {
        tank = { "Pick up each worg Nandos calls." },
        healer = { "Expect extra damage on the tank while worgs are alive." },
        dps = { "Kill the worgs as they arrive, then focus Nandos." },
    },
    overviewTree = {
        { 1, "Wolf Master Nandos", "Pick up each worg Nandos calls. Expect extra damage on the tank while worgs are alive. Kill the worgs as they arrive, then focus Nandos.", 0, 0, nil, nil, nil },
        { 2, "Call Slavering Worg", "Wolf Master Nandos summons 1 Slavering Worg to aid him in battle for 4 min.", 1, 0, 7488, "spell_shadow_chilltouch", nil },
        { 2, "Call Bleak Worg", "Wolf Master Nandos summons 1 Bleak Worg to aid him in battle for 4 min.", 1, 0, 7487, "spell_shadow_chilltouch", nil },
        { 2, "Call Lupine Horror", "Wolf Master Nandos summons 1 Lupine Horror to aid him in battle for 4 min.", 1, 0, 7489, "spell_shadow_chilltouch", nil },
    },
}
J.ShadowfangKeep["Archmage Arugal"] = {
    overview = "Archmage Arugal teleports around the room with |cFF2959D3|Hspell:7587|h[Shadow Port]|h|r, curses players with |cFF2959D3|Hspell:7621|h[Arugal's Curse]|h|r and casts |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r.",
    roles = {
        tank = { "Arugal will teleport away; move to him quickly after each |cFF2959D3|Hspell:7587|h[Shadow Port]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:7621|h[Arugal's Curse]|h|r and heal the target of |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r and spread out to limit |cFF2959D3|Hspell:7803|h[Thundershock]|h|r damage." },
    },
    overviewTree = {
        { 1, "Archmage Arugal", "Arugal will teleport away; move to him quickly after each |cFF2959D3|Hspell:7587|h[Shadow Port]|h|r. Remove |cFF2959D3|Hspell:7621|h[Arugal's Curse]|h|r and heal the target of |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r. Interrupt |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r and spread out to limit |cFF2959D3|Hspell:7803|h[Thundershock]|h|r damage.", 0, 0, nil, nil, nil },
        { 2, "Arugal's Curse", "Archmage Arugal transforms a player into a Shadowfang Glutton, enslaving it to his will for 10 sec.", 1, 0, 7621, "spell_shadow_gathershadows", nil },
        { 2, "Shadow Port", "", 1, 0, 7587, "spell_shadow_antishadow", nil },
        { 2, "Thundershock", "Archmage Arugal inflicts 75 Nature damage to nearby players, stunning them for 5 sec.", 1, 0, 7803, "spell_lightning_lightningbolt01", nil },
        { 2, "Void Bolt", "Archmage Arugal sends a bolt of dark magic at a player, inflicting 1000 Shadow damage.", 1, 0, 22709, "spell_shadow_shadowbolt", nil },
    },
}
J.ShadowfangKeep["Deathsworn Captain (Rare)"] = {
    overview = "The Deathsworn Captain cleaves the group and slows his target with |cFF2959D3|Hspell:9080|h[Hamstring]|h|r.",
    roles = {
        tank = { "Face the Captain away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r." },
        healer = { "Keep the tank healed through |cFF2959D3|Hspell:15496|h[Cleave]|h|r and |cFF2959D3|Hspell:9080|h[Hamstring]|h|r." },
        dps = { "Attack from behind the Captain." },
    },
    overviewTree = {
        { 1, "Deathsworn Captain (Rare)", "Face the Captain away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r. Keep the tank healed through |cFF2959D3|Hspell:15496|h[Cleave]|h|r and |cFF2959D3|Hspell:9080|h[Hamstring]|h|r. Attack from behind the Captain.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "Deathsworn Captain inflicts weapon damage plus 10 to a player and their nearest ally.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Hamstring", "Deathsworn Captain inflicts weapon damage plus 1 to a player, reducing its movement speed by 60% for 10 sec.", 1, 0, 9080, "ability_shockwave", nil },
    },
}

J.BlackfathomDeeps = J.BlackfathomDeeps or {}
J.BlackfathomDeeps["Ghamoo-ra"] = {
    overview = "Ghamoo-ra is a giant turtle who |cFF2959D3|Hspell:5568|h[Trample]|h|rs players in melee range.",
    roles = {
        tank = { "Hold Ghamoo-ra in place; |cFF2959D3|Hspell:5568|h[Trample]|h|r damages everyone near you." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:5568|h[Trample]|h|r." },
        dps = { "Ranged attackers should stay out of melee range." },
    },
    overviewTree = {
        { 1, "Ghamoo-ra", "Hold Ghamoo-ra in place; |cFF2959D3|Hspell:5568|h[Trample]|h|r damages everyone near you. Heal melee players through |cFF2959D3|Hspell:5568|h[Trample]|h|r. Ranged attackers should stay out of melee range.", 0, 0, nil, nil, nil },
        { 2, "Trample", "Ghamoo-ra inflicts normal damage plus 8 to nearby players.", 1, 0, 5568, "spell_nature_natureswrath", nil },
    },
}
J.BlackfathomDeeps["Lady Sarevess"] = {
    overview = "Lady Sarevess is a naga hunter who casts |cFF2959D3|Hspell:8435|h[Forked Lightning]|h|r, roots the group with |cFF2959D3|Hspell:865|h[Frost Nova]|h|r and |cFF2959D3|Hspell:246|h[Slow]|h|rs her target.",
    roles = {
        tank = { "Keep Sarevess facing away from the group to avoid |cFF2959D3|Hspell:8435|h[Forked Lightning]|h|r." },
        healer = { "Dispel |cFF2959D3|Hspell:865|h[Frost Nova]|h|r and |cFF2959D3|Hspell:246|h[Slow]|h|r from players who need to move." },
        dps = { "Stay out of the cone in front of Sarevess." },
    },
    overviewTree = {
        { 1, "Lady Sarevess", "Keep Sarevess facing away from the group to avoid |cFF2959D3|Hspell:8435|h[Forked Lightning]|h|r. Dispel |cFF2959D3|Hspell:865|h[Frost Nova]|h|r and |cFF2959D3|Hspell:246|h[Slow]|h|r from players who need to move. Stay out of the cone in front of Sarevess.", 0, 0, nil, nil, nil },
        { 2, "Forked Lightning", "Lady Sarevess inflicts 5 Nature damage to players in a cone in front of her.", 1, 0, 8435, "spell_nature_chainlightning", nil },
        { 2, "Frost Nova", "Lady Sarevess blasts players near herself for 35 to 38 Frost damage and freezes them in place for up to 8 sec. Damage caused may interrupt the effect.", 1, 0, 865, "spell_frost_frostnova", nil },
        { 2, "Shoot", "Lady Sarevess shoots at a player, inflicting Physical damage.", 1, 0, 6660, "ability_marksmanship", nil },
        { 2, "Slow", "Lady Sarevess slows the player's movement by 150% and their attack speed by 35% for 10 sec.", 1, 0, 246, "spell_nature_slow", nil },
    },
}
J.BlackfathomDeeps["Gelihast"] = {
    overview = "Gelihast is a murloc who traps players in a |cFF2959D3|Hspell:6533|h[Net]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:6533|h[Net]|h|r will root you; keep threat high so Gelihast stays on you." },
        healer = { "Gelihast is a simple fight; keep the tank healed." },
        dps = { "Kill Gelihast quickly." },
    },
    overviewTree = {
        { 1, "Gelihast", "|cFF2959D3|Hspell:6533|h[Net]|h|r will root you; keep threat high so Gelihast stays on you. Gelihast is a simple fight; keep the tank healed. Kill Gelihast quickly.", 0, 0, nil, nil, nil },
        { 2, "Net", "Gelihast immobilizes a player for 10 sec.", 1, 0, 6533, "ability_ensnare", nil },
    },
}
J.BlackfathomDeeps["Lorgus Jett"] = {
    overview = "Lorgus Jett is a Twilight's Hammer commander who fights alongside his guards.",
    roles = {
        tank = { "Pull Lorgus away from other Twilight's Hammer groups." },
        healer = { "Focus healing on the tank." },
        dps = { "Interrupt any spells Lorgus casts." },
    },
    overviewTree = {
        { 1, "Lorgus Jett", "Pull Lorgus away from other Twilight's Hammer groups. Focus healing on the tank. Interrupt any spells Lorgus casts.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "", 1, 0, 12167, nil, nil },
        { 2, "Lightning Shield", "", 1, 0, 12550, nil, nil },
    },
}
J.BlackfathomDeeps["Baron Aquanis"] = {
    overview = "Baron Aquanis is a water elemental who is summoned from the Strange Water Globe.",
    roles = {
        tank = { "Pick up Baron Aquanis as soon as he appears." },
        healer = { "Focus healing on the tank." },
        dps = { "Burn Aquanis down quickly." },
    },
    overviewTree = {
        { 1, "Baron Aquanis", "Pick up Baron Aquanis as soon as he appears. Focus healing on the tank. Burn Aquanis down quickly.", 0, 0, nil, nil, nil },
        { 2, "Frostbolt", "", 1, 0, 15043, nil, nil },
        { 2, "Frost Nova", "", 1, 0, 15531, nil, nil },
    },
}
J.BlackfathomDeeps["Twilight Lord Kelris"] = {
    overview = "Twilight Lord Kelris casts |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and puts players to |cFF2959D3|Hspell:8399|h[Sleep]|h|r.",
    roles = {
        tank = { "Keep Kelris's attention; he may target others with |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r." },
        healer = { "Dispel |cFF2959D3|Hspell:8399|h[Sleep]|h|r from sleeping players." },
        dps = { "Interrupt |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and |cFF2959D3|Hspell:8399|h[Sleep]|h|r." },
    },
    overviewTree = {
        { 1, "Twilight Lord Kelris", "Keep Kelris's attention; he may target others with |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r. Dispel |cFF2959D3|Hspell:8399|h[Sleep]|h|r from sleeping players. Interrupt |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and |cFF2959D3|Hspell:8399|h[Sleep]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Mind Blast", "Twilight Lord Kelris inflicts Shadow damage to a player, but causes a high amount of threat.", 1, 0, 15587, "spell_shadow_unholyfrenzy", nil },
        { 2, "Sleep", "Twilight Lord Kelris puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them.", 1, 0, 8399, "spell_nature_sleep", nil },
    },
}
J.BlackfathomDeeps["Old Serra'kis"] = {
    overview = "Old Serra'kis is a large shark that patrols the sunken halls.",
    roles = {
        tank = { "Hold Serra'kis and face it away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Serra'kis." },
    },
    overviewTree = {
        { 1, "Old Serra'kis", "Hold Serra'kis and face it away from the group. Focus healing on the tank. Attack from behind Serra'kis.", 0, 0, nil, nil, nil },
        { 2, "Leech Pulse", "", 1, 0, 8433, nil, nil },
    },
}
J.BlackfathomDeeps["Aku'mai"] = {
    overview = "Aku'mai is a massive hydra who grows more dangerous as the fight goes on, entering |cFF2959D3|Hspell:3490|h[Frenzied Rage]|h|r and filling the area with |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r.",
    roles = {
        tank = { "Keep Aku'mai facing away from the group and use cooldowns when |cFF2959D3|Hspell:3490|h[Frenzied Rage]|h|r begins." },
        healer = { "Expect heavy damage on the tank during |cFF2959D3|Hspell:3490|h[Frenzied Rage]|h|r; cure poisons from |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r.", "Save damage cooldowns for the end of the fight." },
    },
    overviewTree = {
        { 1, "Aku'mai", "Keep Aku'mai facing away from the group and use cooldowns when |cFF2959D3|Hspell:3490|h[Frenzied Rage]|h|r begins. Expect heavy damage on the tank during |cFF2959D3|Hspell:3490|h[Frenzied Rage]|h|r; cure poisons from |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r. Move out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r. Save damage cooldowns for the end of the fight.", 0, 0, nil, nil, nil },
        { 2, "Frenzied Rage", "Aku'mai increases his attack speed by 75% for 5 sec., but reduces the Physical damage dealt by 15.", 1, 0, 3490, "spell_shadow_unholyfrenzy", nil },
        { 2, "Poison Cloud", "Aku'mai inflicts 50 Nature damage to nearby players every 5 sec. for 45 sec.", 1, 0, 3815, "spell_nature_regenerate", nil },
    },
}

J.TheStockade = J.TheStockade or {}
J.TheStockade["Targorr the Dread"] = {
    overview = "Targorr the Dread |cFF2959D3|Hspell:3391|h[Thrash]|h|res his target and |cFF2959D3|Hspell:8599|h[Enrage]|h|rs at low health.",
    roles = {
        tank = { "Use a cooldown when Targorr |cFF2959D3|Hspell:8599|h[Enrage]|h|rs." },
        healer = { "Keep the tank topped up; |cFF2959D3|Hspell:3391|h[Thrash]|h|r can hit several times in a row." },
        dps = { "Burn Targorr down quickly once he |cFF2959D3|Hspell:8599|h[Enrage]|h|rs." },
    },
    overviewTree = {
        { 1, "Targorr the Dread", "Use a cooldown when Targorr |cFF2959D3|Hspell:8599|h[Enrage]|h|rs. Keep the tank topped up; |cFF2959D3|Hspell:3391|h[Thrash]|h|r can hit several times in a row. Burn Targorr down quickly once he |cFF2959D3|Hspell:8599|h[Enrage]|h|rs.", 0, 0, nil, nil, nil },
        { 2, "Enrage", "", 1, 0, 8599, "spell_shadow_unholyfrenzy", nil },
        { 2, "Thrash", "Targorr the Dread gives himself 2 extra attacks.", 1, 0, 3391, "ability_ghoulfrenzy", nil },
    },
}
J.TheStockade["Kam Deepfury"] = {
    overview = "Kam Deepfury is a shield warrior who blocks attacks and stuns with |cFF2959D3|Hspell:8242|h[Shield Slam]|h|r.",
    roles = {
        tank = { "Hold Kam's attention; |cFF2959D3|Hspell:8242|h[Shield Slam]|h|r will stun you." },
        healer = { "Kam deals little damage; keep the tank healed." },
        dps = { "Kam is hard to damage from the front; attack from behind." },
    },
    overviewTree = {
        { 1, "Kam Deepfury", "Hold Kam's attention; |cFF2959D3|Hspell:8242|h[Shield Slam]|h|r will stun you. Kam deals little damage; keep the tank healed. Kam is hard to damage from the front; attack from behind.", 0, 0, nil, nil, nil },
        { 2, "Defensive Stance", "Kam Deepfury assumes a defensive stance that generates rage when the warrior is hit, as well as reducing rage decay while the warrior is out of combat. Lasts 3 min.", 1, 0, 7164, "ability_warrior_defensivestance", nil },
        { 2, "Improved Blocking", "Kam Deepfury increases his chance to block by 75% for 6 sec.", 1, 0, 3419, "spell_fire_firearmor", nil },
        { 2, "Shield Slam", "Kam Deepfury inflicts 20 damage to a player, stunning them for 2 sec.", 1, 0, 8242, "ability_warrior_shieldbash", nil },
    },
}
J.TheStockade["Hamhock"] = {
    overview = "Hamhock casts |cFF2959D3|Hspell:421|h[Chain Lightning]|h|r and increases his attack speed with |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r.",
    roles = {
        tank = { "Expect Hamhock to hit harder during |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r." },
        healer = { "Spread out to reduce |cFF2959D3|Hspell:421|h[Chain Lightning]|h|r damage." },
        dps = { "Interrupt |cFF2959D3|Hspell:421|h[Chain Lightning]|h|r." },
    },
    overviewTree = {
        { 1, "Hamhock", "Expect Hamhock to hit harder during |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r. Spread out to reduce |cFF2959D3|Hspell:421|h[Chain Lightning]|h|r damage. Interrupt |cFF2959D3|Hspell:421|h[Chain Lightning]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Bloodlust", "Hamhock increases an ally's attack speed by 30% for 30 sec.", 1, 0, 6742, "spell_nature_bloodlust", nil },
        { 2, "Chain Lightning", "Hamhock hurls a lightning bolt at the player, dealing 208 to 236 Nature damage and then jumping to additional nearby players. Each jump reduces the damage by 30%. Affects 3 total targets.", 1, 0, 421, "spell_nature_chainlightning", nil },
    },
}
J.TheStockade["Dextren Ward"] = {
    overview = "Dextren Ward sends players running with |cFF2959D3|Hspell:5246|h[Intimidating Shout]|h|r.",
    roles = {
        tank = { "Taunt Dextren back after |cFF2959D3|Hspell:5246|h[Intimidating Shout]|h|r." },
        healer = { "Use fear-breaking effects on |cFF2959D3|Hspell:5246|h[Intimidating Shout]|h|r." },
        dps = { "Spread out so feared players do not pull extra enemies." },
    },
    overviewTree = {
        { 1, "Dextren Ward", "Taunt Dextren back after |cFF2959D3|Hspell:5246|h[Intimidating Shout]|h|r. Use fear-breaking effects on |cFF2959D3|Hspell:5246|h[Intimidating Shout]|h|r. Spread out so feared players do not pull extra enemies.", 0, 0, nil, nil, nil },
        { 2, "Intimidating Shout", "Dextren Ward shouts, causing the targeted player to cower in fear. Up to 5 players within 8 yds will flee in fear. Lasts 8 sec.", 1, 0, 5246, "ability_golemthunderclap", nil },
        { 2, "Strike", "Dextren Ward strikes at a player, inflicting weapon damage plus 5.", 1, 0, 11976, "ability_rogue_ambush", nil },
    },
}
J.TheStockade["Bruegal Ironknuckle (Rare)"] = {
    overview = "Bruegal Ironknuckle is a rare dwarf prisoner who fights in melee.",
    roles = {
        tank = { "Face Bruegal away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Bruegal." },
    },
    overviewTree = {
        { 1, "Bruegal Ironknuckle (Rare)", "Face Bruegal away from the group. Focus healing on the tank. Attack from behind Bruegal.", 0, 0, nil, nil, nil },
    },
}
J.TheStockade["Bazil Thredd"] = {
    overview = "Bazil Thredd buffs his allies with |cFF2959D3|Hspell:9128|h[Battle Shout]|h|r and stuns players with |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r.",
    roles = {
        tank = { "Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r after it lands." },
        healer = { "Heal players stunned in |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r quickly." },
    },
    overviewTree = {
        { 1, "Bazil Thredd", "Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r after it lands. Heal players stunned in |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r. Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r quickly.", 0, 0, nil, nil, nil },
        { 2, "Battle Shout", "Bazil Thredd increases the melee attack power of nearby allies by 4 for 2 min.", 1, 0, 9128, "ability_warrior_battleshout", nil },
        { 2, "Smoke Bomb", "Bazil Thredd casts a smoke bomb, stunning nearby players for 4 sec.", 1, 0, 7964, "ability_hibernation", nil },
    },
}

J.RazorfenKraul = J.RazorfenKraul or {}
J.RazorfenKraul["Roogug"] = {
    overview = "Roogug is a geomancer who calls Earth Rumblers to his side and casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.",
    roles = {
        tank = { "Pick up each Earth Rumbler as it appears." },
        healer = { "Heal the target of |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r and kill the Earth Rumblers." },
    },
    overviewTree = {
        { 1, "Roogug", "Pick up each Earth Rumbler as it appears. Heal the target of |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r. Interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r and kill the Earth Rumblers.", 0, 0, nil, nil, nil },
        { 2, "Summon Earth Rumbler", "Roogug summons 1 Stone Rumbler to accompany himself until dismissed.", 1, 0, 8270, "spell_nature_earthquake", nil },
        { 2, "Lightning Bolt", "Roogug blasts a player with lightning, inflicting Nature damage.", 1, 0, 9532, "spell_nature_lightning", nil },
    },
}
J.RazorfenKraul["Aggem Thorncurse"] = {
    overview = "Aggem Thorncurse summons a Boar Spirit, heals with |cFF2959D3|Hspell:14900|h[Chain Heal]|h|r and buffs his allies with |cFF2959D3|Hspell:6192|h[Battle Shout]|h|r.",
    roles = {
        tank = { "Pick up the Boar Spirit when it is summoned." },
        healer = { "Focus healing on the tank while the Boar Spirit is alive." },
        dps = { "Interrupt |cFF2959D3|Hspell:14900|h[Chain Heal]|h|r, then kill the Boar Spirit." },
    },
    overviewTree = {
        { 1, "Aggem Thorncurse", "Pick up the Boar Spirit when it is summoned. Focus healing on the tank while the Boar Spirit is alive. Interrupt |cFF2959D3|Hspell:14900|h[Chain Heal]|h|r, then kill the Boar Spirit.", 0, 0, nil, nil, nil },
        { 2, "Summon Boar Spirit", "Aggem Thorncurse summons 1 Boar Spirit to aid him in battle for 4 min.", 1, 0, 8286, "spell_magic_polymorphpig", nil },
        { 2, "Chain Heal", "Aggem Thorncurse infuses a wounded ally with healing energy that spreads to another nearby ally. The spell affects up to 3 targets, but the healing energy is diminished by 50% for each successive target.", 1, 0, 14900, "spell_nature_healingwavegreater", nil },
        { 2, "Battle Shout", "Aggem Thorncurse shouts, increasing the melee attack power of all party or raid members within 20 yards by 36. Lasts 3 min.", 1, 0, 6192, "ability_warrior_battleshout", nil },
    },
}
J.RazorfenKraul["Death Speaker Jargba"] = {
    overview = "Death Speaker Jargba casts |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r and takes control of players with |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r.",
    roles = {
        tank = { "Keep Jargba's attention; he will turn your allies against you with |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r." },
        healer = { "Be ready to heal anyone attacked by a mind-controlled ally." },
        dps = { "Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Death Speaker Jargba", "Keep Jargba's attention; he will turn your allies against you with |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r. Be ready to heal anyone attacked by a mind-controlled ally. Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Dominate Mind", "Death Speaker Jargba takes control of a humanoid player up to level 25 for 15 sec.", 1, 0, 14515, "spell_shadow_shadowworddominate", nil },
        { 2, "Shadow Bolt", "Death Speaker Jargba hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1, 0, 9613, "spell_shadow_shadowbolt", nil },
    },
}
J.RazorfenKraul["Overlord Ramtusk"] = {
    overview = "Overlord Ramtusk slows the group with |cFF2959D3|Hspell:15548|h[Thunderclap]|h|r and spins through them with |cFF2959D3|Hspell:8259|h[Whirling Barrage]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:15548|h[Thunderclap]|h|r slows your attacks; use cooldowns if needed." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:8259|h[Whirling Barrage]|h|r." },
        dps = { "Melee should move away during |cFF2959D3|Hspell:8259|h[Whirling Barrage]|h|r." },
    },
    overviewTree = {
        { 1, "Overlord Ramtusk", "|cFF2959D3|Hspell:15548|h[Thunderclap]|h|r slows your attacks; use cooldowns if needed. Heal everyone hit by |cFF2959D3|Hspell:8259|h[Whirling Barrage]|h|r. Melee should move away during |cFF2959D3|Hspell:8259|h[Whirling Barrage]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Thunderclap", "Overlord Ramtusk inflicts 37 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec.", 1, 0, 15548, "spell_nature_thunderclap", nil },
        { 2, "Whirling Barrage", "Overlord Ramtusk inflicts normal damage plus 50 to nearby players.", 1, 0, 8259, "inv_spear_05", nil },
    },
}
J.RazorfenKraul["Agathelos the Raging"] = {
    overview = "Agathelos is a boar who |cFF2959D3|Hspell:8269|h[Enrage]|h|rs and charges players with |cFF2959D3|Hspell:8260|h[Rushing Charge]|h|r.",
    roles = {
        tank = { "Use a cooldown when Agathelos |cFF2959D3|Hspell:8269|h[Enrage]|h|rs." },
        healer = { "Heal whoever is hit by |cFF2959D3|Hspell:8260|h[Rushing Charge]|h|r." },
        dps = { "Kill Agathelos quickly after he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs." },
    },
    overviewTree = {
        { 1, "Agathelos the Raging", "Use a cooldown when Agathelos |cFF2959D3|Hspell:8269|h[Enrage]|h|rs. Heal whoever is hit by |cFF2959D3|Hspell:8260|h[Rushing Charge]|h|r. Kill Agathelos quickly after he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs.", 0, 0, nil, nil, nil },
        { 2, "Enrage", "Agathelos the Raging increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min.", 1, 0, 8269, "spell_shadow_unholyfrenzy", nil },
        { 2, "Rushing Charge", "Agathelos the Raging increases his movement speed by 180% for 4 sec. and causes it to inflict an additional 610 damage on its first attack.", 1, 0, 8260, "ability_warstomp", nil },
    },
}
J.RazorfenKraul["Charlga Razorflank"] = {
    overview = "Charlga is a priestess who heals her allies with |cFF2959D3|Hspell:6077|h[Renew]|h|r, casts |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r and burns mana with |cFF2959D3|Hspell:8358|h[Mana Spike]|h|r.",
    roles = {
        tank = { "Keep Charlga in place so your group can interrupt her." },
        healer = { "Spread out from other players to reduce |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r damage." },
        dps = { "Interrupt |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r and dispel |cFF2959D3|Hspell:6077|h[Renew]|h|r from Charlga." },
    },
    overviewTree = {
        { 1, "Charlga Razorflank", "Keep Charlga in place so your group can interrupt her. Spread out from other players to reduce |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r damage. Interrupt |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r and dispel |cFF2959D3|Hspell:6077|h[Renew]|h|r from Charlga.", 0, 0, nil, nil, nil },
        { 2, "Purity", "Charlga Razorflank makes himself immune to all attacks and spells for 2 sec.", 1, 0, 8361, "spell_holy_holybolt", nil },
        { 2, "Chain Bolt", "Charlga Razorflank strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 3 targets, causing 147 Nature damage to each.", 1, 0, 8292, "spell_nature_chainlightning", nil },
        { 2, "Renew", "Charlga Razorflank heals the target of 205 damage over 15 sec.", 1, 0, 6077, "spell_holy_renew", nil },
        { 2, "Mana Spike", "Charlga Razorflank restores his mana.", 1, 0, 8358, "spell_holy_heal", nil },
    },
}
J.RazorfenKraul["Blind Hunter (Rare)"] = {
    overview = "The Blind Hunter is a giant bat that silences nearby players with |cFF2959D3|Hspell:8281|h[Sonic Burst]|h|r.",
    roles = {
        tank = { "Hold the Blind Hunter's attention; |cFF2959D3|Hspell:3242|h[Ravage]|h|r will hit you hard." },
        healer = { "Stay out of |cFF2959D3|Hspell:8281|h[Sonic Burst]|h|r range so you can keep casting." },
        dps = { "Casters should stay out of |cFF2959D3|Hspell:8281|h[Sonic Burst]|h|r range." },
    },
    overviewTree = {
        { 1, "Blind Hunter (Rare)", "Hold the Blind Hunter's attention; |cFF2959D3|Hspell:3242|h[Ravage]|h|r will hit you hard. Stay out of |cFF2959D3|Hspell:8281|h[Sonic Burst]|h|r range so you can keep casting. Casters should stay out of |cFF2959D3|Hspell:8281|h[Sonic Burst]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Sonic Burst", "Blind Hunter inflicts normal damage plus 3 on nearby players, preventing them from spellcasting for 10 sec.", 1, 0, 8281, "spell_shadow_teleport", nil },
        { 2, "Ravage", "Blind Hunter inflicts normal damage plus 3 to a player, stunning them for 2 sec.", 1, 0, 3242, "ability_ghoulfrenzy", nil },
    },
}
J.RazorfenKraul["Earthcaller Halmgar (Rare)"] = {
    overview = "Earthcaller Halmgar casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r, drops |cFF2959D3|Hspell:2484|h[Earthbind Totem]|h|r and calls an Earth Rumbler.",
    roles = {
        tank = { "Pick up the Earth Rumbler when it appears." },
        healer = { "Heal the target of |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
        dps = { "Destroy |cFF2959D3|Hspell:2484|h[Earthbind Totem]|h|r and interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Earthcaller Halmgar (Rare)", "Pick up the Earth Rumbler when it appears. Heal the target of |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r. Destroy |cFF2959D3|Hspell:2484|h[Earthbind Totem]|h|r and interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Earthcaller Halmgar blasts a player with lightning, inflicting Nature damage.", 1, 0, 9532, "spell_nature_lightning", nil },
        { 2, "Earthbind Totem", "Earthcaller Halmgar summons an Earthbind Totem with 5 health at the feet of himself for 45 sec that slows the movement speed of players within 10 yards.", 1, 0, 2484, "spell_nature_strengthofearthtotem02", nil },
        { 2, "Summon Earth Rumbler", "Earthcaller Halmgar summons 1 Stone Rumbler to accompany himself until dismissed.", 1, 0, 8270, "spell_nature_earthquake", nil },
    },
}

J.Gnomeregan = J.Gnomeregan or {}
J.Gnomeregan["Grubbis"] = {
    overview = "Grubbis is a trogg who fights alongside his pet basilisk, Chomper.",
    roles = {
        tank = { "Pick up both Grubbis and Chomper." },
        healer = { "Focus healing on the tank." },
        dps = { "Kill Chomper first, then Grubbis." },
    },
    overviewTree = {
        { 1, "Grubbis", "Pick up both Grubbis and Chomper. Focus healing on the tank. Kill Chomper first, then Grubbis.", 0, 0, nil, nil, nil },
        { 2, "Strike", "Grubbis inflicts Physical damage to his current target.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 1, "Chomper", "Chomper fights alongside Grubbis.", 1, 0, nil, nil, 4906 },
    },
    sections = {
        { 2, "Strike", "Grubbis inflicts Physical damage to his current target.", 0, 0, nil, "ability_rogue_ambush", nil },
        { 1, "Chomper", "Chomper fights alongside Grubbis.", 0, 0, nil, nil, 4906 },
    },
}
J.Gnomeregan["Viscous Fallout"] = {
    overview = "Viscous Fallout is a toxic ooze who poisons the group with |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r.",
    roles = {
        tank = { "Hold Viscous Fallout in place." },
        healer = { "Cure poison from |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r." },
        dps = { "Burn Viscous Fallout quickly." },
    },
    overviewTree = {
        { 1, "Viscous Fallout", "Hold Viscous Fallout in place. Cure poison from |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r. Burn Viscous Fallout quickly.", 0, 0, nil, nil, nil },
        { 2, "Toxic Volley", "Viscous Fallout unleashes a volley of toxin, inflicting 56 Nature damage to all players within 45 yards and 7 Nature damage every 3 seconds for 15 sec.", 1, 512, nil, "spell_nature_corrosivebreath", nil },
    },
    sections = {
        { 2, "Toxic Volley", "Viscous Fallout unleashes a volley of toxin, inflicting 56 Nature damage to all players within 45 yards and 7 Nature damage every 3 seconds for 15 sec.", 0, 512, nil, "spell_nature_corrosivebreath", nil },
    },
}
J.Gnomeregan["Electrocutioner 6000"] = {
    overview = "Electrocutioner 6000 shocks its target and blasts the group with |cFF2959D3|Hspell:11082|h[Megavolt]|h|r and |cFF2959D3|Hspell:11085|h[Chain Bolt]|h|r.",
    roles = {
        tank = { "Face Electrocutioner away from the group to avoid |cFF2959D3|Hspell:11082|h[Megavolt]|h|r." },
        healer = { "Spread out from other players to reduce |cFF2959D3|Hspell:11085|h[Chain Bolt]|h|r damage." },
        dps = { "Interrupt |cFF2959D3|Hspell:11082|h[Megavolt]|h|r and |cFF2959D3|Hspell:11085|h[Chain Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Electrocutioner 6000", "Face Electrocutioner away from the group to avoid |cFF2959D3|Hspell:11082|h[Megavolt]|h|r. Spread out from other players to reduce |cFF2959D3|Hspell:11085|h[Chain Bolt]|h|r damage. Interrupt |cFF2959D3|Hspell:11082|h[Megavolt]|h|r and |cFF2959D3|Hspell:11085|h[Chain Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Megavolt", "Electrocutioner 6000 inflicts Nature damage to all players in front of him.", 1, 64, 11082, "spell_nature_chainlightning", nil },
        { 2, "Shock", "Electrocutioner 6000 throws a bolt of lightning at his current target, inflicting 269 Nature damage.", 1, 0, 11084, "spell_nature_wispheal", nil },
        { 2, "Chain Bolt", "Electrocutioner 6000 strikes his current target with a lightning bolt that arcs to 3 nearby targets, inflicting 147 Nature damage to each target.", 1, 64, 11085, "spell_nature_chainlightning", nil },
    },
    sections = {
        { 2, "Megavolt", "Electrocutioner 6000 inflicts Nature damage to all players in front of him.", 0, 64, 11082, "spell_nature_chainlightning", nil },
        { 2, "Shock", "Electrocutioner 6000 throws a bolt of lightning at his current target, inflicting 269 Nature damage.", 0, 0, 11084, "spell_nature_wispheal", nil },
        { 2, "Chain Bolt", "Electrocutioner 6000 strikes his current target with a lightning bolt that arcs to 3 nearby targets, inflicting 147 Nature damage to each target.", 0, 64, 11085, "spell_nature_chainlightning", nil },
    },
}
J.Gnomeregan["Crowd Pummeler 9-60"] = {
    overview = "Crowd Pummeler 9-60 crushes everyone nearby with |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|r and |cFF2959D3|Hspell:5568|h[Trample]|h|r.",
    roles = {
        tank = { "Face the Pummeler away from the group so only you take |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|r and |cFF2959D3|Hspell:5568|h[Trample]|h|r." },
        dps = { "Ranged attackers should stay out of melee range." },
    },
    overviewTree = {
        { 1, "Crowd Pummeler 9-60", "Face the Pummeler away from the group so only you take |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r. Heal melee players through |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|r and |cFF2959D3|Hspell:5568|h[Trample]|h|r. Ranged attackers should stay out of melee range.", 0, 0, nil, nil, nil },
        { 2, "Arcing Smash", "Crowd Pummeler 9-60 lashes out in a vicious arc, inflicting Physical damage to players in front of it.", 1, 0, 8374, "ability_warrior_cleave", nil },
        { 2, "Crowd Pummel", "Crowd Pummeler 9-60 pummels players within 10 yards, inflicting Physical damage and interrupting spell casting for 5 sec.", 1, 0, 10887, "inv_gauntlets_04", nil },
        { 2, "Trample", "Crowd Pummeler 9-60 tramples players within 10 yards, inflicting Physical damage.", 1, 0, 5568, "spell_nature_natureswrath", nil },
    },
    sections = {
        { 2, "Arcing Smash", "Crowd Pummeler 9-60 lashes out in a vicious arc, inflicting Physical damage to players in front of it.", 0, 0, 8374, "ability_warrior_cleave", nil },
        { 2, "Crowd Pummel", "Crowd Pummeler 9-60 pummels players within 10 yards, inflicting Physical damage and interrupting spell casting for 5 sec.", 0, 0, 10887, "inv_gauntlets_04", nil },
        { 2, "Trample", "Crowd Pummeler 9-60 tramples players within 10 yards, inflicting Physical damage.", 0, 0, 5568, "spell_nature_natureswrath", nil },
    },
}
J.Gnomeregan["Mekgineer Thermaplugg"] = {
    overview = "Mekgineer Thermaplugg sends Walking Bombs out of the room's vents while blasting players with |cFF2959D3Steam Blast|r and |cFF2959D3Welding Beam|r.",
    roles = {
        tank = { "Hold Thermaplugg in the middle of the room." },
        healer = { "Heal players hit by Walking Bomb |cFF2959D3Detonate|r." },
        dps = { "Press the buttons to close the vents, and kill the Walking Bombs before they reach the group." },
    },
    overviewTree = {
        { 1, "Mekgineer Thermaplugg", "Hold Thermaplugg in the middle of the room. Heal players hit by Walking Bomb |cFF2959D3Detonate|r. Press the buttons to close the vents, and kill the Walking Bombs before they reach the group.", 0, 0, nil, nil, nil },
        { 2, "Steam Blast", "Mekgineer Thermaplugg blasts his current target with steam, inflicting 135.5 Fire damage and knocking them back.", 1, 64, nil, nil, nil },
        { 2, "Pound", "Mekgineer Thermaplugg pounds his current target, inflicting Physical damage and disorienting them for 2 sec.", 1, 0, nil, nil, nil },
        { 2, "Welding Beam", "Mekgineer Thermplugg blasts his current target with a welding beam, inflicting 250 Nature damage over 5 sec.", 1, 64, nil, nil, nil },
        { 1, "Walking Bomb", "Mekgineer Thermaplugg activates a nearby bomb assembly, causing it to periodically release Walking Bombs that attack a random player. Walking Bombs will continue to spawn until the red switch on the side of the assembly is activated.", 1, 32, nil, nil, 6977 },
        { 2, "Detonate", "Walking Bomb detonates when it reaches its target, inflicting 250 Fire damage to all players within 10 yards.", 2, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Steam Blast", "Mekgineer Thermaplugg blasts his current target with steam, inflicting 135.5 Fire damage and knocking them back.", 0, 64, nil, nil, nil },
        { 2, "Pound", "Mekgineer Thermaplugg pounds his current target, inflicting Physical damage and disorienting them for 2 sec.", 0, 0, nil, nil, nil },
        { 2, "Welding Beam", "Mekgineer Thermplugg blasts his current target with a welding beam, inflicting 250 Nature damage over 5 sec.", 0, 64, nil, nil, nil },
        { 1, "Walking Bomb", "Mekgineer Thermaplugg activates a nearby bomb assembly, causing it to periodically release Walking Bombs that attack a random player. Walking Bombs will continue to spawn until the red switch on the side of the assembly is activated.", 0, 32, nil, nil, 6977 },
        { 2, "Detonate", "Walking Bomb detonates when it reaches its target, inflicting 250 Fire damage to all players within 10 yards.", 1, 0, nil, nil, nil },
    },
}
J.Gnomeregan["Dark Iron Ambassador (Rare)"] = {
    overview = "The Dark Iron Ambassador casts |cFF2959D3|Hspell:9053|h[Fireball]|h|r and summons a Burning Servant.",
    roles = {
        tank = { "Pick up the Burning Servant." },
        healer = { "Heal the target of |cFF2959D3|Hspell:9053|h[Fireball]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9053|h[Fireball]|h|r and kill the Burning Servant." },
    },
    overviewTree = {
        { 1, "Dark Iron Ambassador (Rare)", "Pick up the Burning Servant. Heal the target of |cFF2959D3|Hspell:9053|h[Fireball]|h|r. Interrupt |cFF2959D3|Hspell:9053|h[Fireball]|h|r and kill the Burning Servant.", 0, 0, nil, nil, nil },
        { 2, "Summon Burning Servant", "Dark Iron Ambassador summons 1 Burning Servant to aid him in battle for 4 min.", 1, 0, 10870, "spell_fire_fire", nil },
        { 2, "Fireball", "Dark Iron Ambassador inflicts Fire damage to a player.", 1, 0, 9053, "spell_fire_flamebolt", nil },
        { 2, "Fire Shield II", "Dark Iron Ambassador surrounds an ally with a shield of flame that inflicts 19 Fire damage to nearby players every 3 sec. Lasts 1 min.", 1, 0, 184, "spell_fire_immolation", nil },
    },
}

J.ExcavationSite = J.ExcavationSite or {}
J.ExcavationSite["Saltspine"] = {
    overview = "Saltspine bleeds its target with |cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r and kicks up a |cFF2959D3|Hspell:1316382|h[Dust Storm]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r slows you; keep Saltspine in place." },
        healer = { "Heal through |cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r on the tank." },
        dps = { "Stay out of the |cFF2959D3|Hspell:1316382|h[Dust Storm]|h|r." },
    },
    overviewTree = {
        { 1, "Saltspine", "|cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r slows you; keep Saltspine in place. Heal through |cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r on the tank. Stay out of the |cFF2959D3|Hspell:1316382|h[Dust Storm]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Tendon Rip", "Saltspine reduces a player's movement speed by 71% for 8 sec.", 1, 0, 3604, "ability_criticalstrike", nil },
        { 2, "Dust Storm", "Saltspine kicks up dust, inflicting 35 Physical damage to players within 10 yds and reducing hit chance with attacks by 25%.", 1, 0, 1316382, "spell_shadow_mindsteal", nil },
    },
}
J.ExcavationSite["Shadetooth"] = {
    overview = "Shadetooth fears the group with |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r, bleeds its target with |cFF2959D3|Hspell:12054|h[Rend]|h|r and |cFF2959D3|Hspell:1284435|h[Enrage]|h|rs.",
    roles = {
        tank = { "Use a cooldown when Shadetooth |cFF2959D3|Hspell:1284435|h[Enrage]|h|rs and taunt it back after |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:12054|h[Rend]|h|r and |cFF2959D3|Hspell:3427|h[Infected Wound]|h|r." },
        dps = { "Spread out so feared players do not pull extra enemies." },
    },
    overviewTree = {
        { 1, "Shadetooth", "Use a cooldown when Shadetooth |cFF2959D3|Hspell:1284435|h[Enrage]|h|rs and taunt it back after |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r. Heal through |cFF2959D3|Hspell:12054|h[Rend]|h|r and |cFF2959D3|Hspell:3427|h[Infected Wound]|h|r. Spread out so feared players do not pull extra enemies.", 0, 0, nil, nil, nil },
        { 2, "Terrifying Roar", "Shadetooth causes nearby players to flee in fear for 5 sec.", 1, 0, 14100, "ability_devour", nil },
        { 2, "Enrage", "", 1, 0, 1284435, "spell_shadow_unholyfrenzy", nil },
        { 2, "Rend", "Shadetooth inflicts Physical damage to a player every 3 sec. for 15 sec.", 1, 0, 12054, "ability_gouge", nil },
        { 2, "Infected Wound", "Shadetooth increases the Physical damage taken by a player by 21 for 5 min.", 1, 0, 3427, "spell_nature_nullifydisease", nil },
    },
}
J.ExcavationSite["Highland Horror"] = {
    overview = "The Highland Horror is a large beast that fights in melee.",
    roles = {
        tank = { "Face the Highland Horror away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind." },
    },
    overviewTree = {
        { 1, "Highland Horror", "Face the Highland Horror away from the group. Focus healing on the tank. Attack from behind.", 0, 0, nil, nil, nil },
        { 2, "Wild Regeneration", "", 1, 0, 9616, nil, nil },
        { 2, "Entangling Roots", "", 1, 0, 1316480, nil, nil },
        { 2, "Intense Heat", "", 1, 0, 1309071, nil, nil },
    },
}
J.ExcavationSite["Relic Guardian"] = {
    overview = "The Relic Guardian is an ancient construct that slows with |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r, cleaves with |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r and uses |cFF2959D3|Hspell:11876|h[War Stomp]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you far." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r and |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r." },
        dps = { "Stay behind the Guardian to avoid |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r." },
    },
    overviewTree = {
        { 1, "Relic Guardian", "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you far. Heal melee players through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r and |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r. Stay behind the Guardian to avoid |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Thunderclap", "Relic Guardian inflicts 24 to 26 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec.", 1, 0, 8078, "spell_nature_thunderclap", nil },
        { 2, "Arcing Smash", "Relic Guardian lashes out in a vicious arc, inflicting damage to players in a cone in front of him.", 1, 0, 8374, "ability_warrior_cleave", nil },
        { 2, "Knock Away", "Relic Guardian inflicts normal damage plus 30 to a player and knocks it back.", 1, 0, 10101, "inv_gauntlets_05", nil },
        { 2, "War Stomp", "Relic Guardian inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec.", 1, 0, 11876, "ability_bullrush", nil },
    },
}

J.CityofDalaran = J.CityofDalaran or {}
J.CityofDalaran["Atrexis the Grave Knight"] = {
    overview = "Atrexis the Grave Knight raises the dead to fight for him and grows stronger with |cFF2959D3|Hspell:1303264|h[Unholy Frenzy]|h|r.",
    roles = {
        tank = { "Pick up the undead raised by |cFF2959D3|Hspell:1303266|h[Raise Dead]|h|r." },
        healer = { "Expect heavy damage on the tank during |cFF2959D3|Hspell:1303264|h[Unholy Frenzy]|h|r." },
        dps = { "Kill the raised undead quickly, then focus Atrexis." },
    },
    overviewTree = {
        { 1, "Atrexis the Grave Knight", "Pick up the undead raised by |cFF2959D3|Hspell:1303266|h[Raise Dead]|h|r. Expect heavy damage on the tank during |cFF2959D3|Hspell:1303264|h[Unholy Frenzy]|h|r. Kill the raised undead quickly, then focus Atrexis.", 0, 0, nil, nil, nil },
        { 2, "Disarm", "Atrexis the Grave Knight disarms a player, forcing them to stop wielding its weapon for 6 sec.", 1, 0, 6713, "ability_warrior_disarm", nil },
        { 2, "Raise Dead", "", 1, 0, 1303266, "spell_shadow_raisedead", nil },
        { 2, "Unholy Frenzy", "Atrexis the Grave Knight increases an ally's attack speed by 75% for 20 sec, but also inflicts 2 Nature damage to that ally every 2 sec.", 1, 0, 1303264, "spell_shadow_unholyfrenzy", nil },
        { 2, "Thrash", "Atrexis the Grave Knight gives himself 2 extra attacks.", 1, 0, 3391, "ability_ghoulfrenzy", nil },
        { 2, "Strike", "Atrexis the Grave Knight strikes at a player, inflicting weapon damage plus 8.", 1, 0, 12057, "ability_rogue_ambush", nil },
    },
}
J.CityofDalaran["Arcane Anomaly"] = {
    overview = "The Arcane Anomaly fires |cFF2959D3|Hspell:1240682|h[Arcane Bolt]|h|r and |cFF2959D3|Hspell:1241501|h[Focal Blast]|h|r at the group.",
    roles = {
        tank = { "Hold the Anomaly's attention." },
        healer = { "Heal the targets of |cFF2959D3|Hspell:1241501|h[Focal Blast]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:1240682|h[Arcane Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Arcane Anomaly", "Hold the Anomaly's attention. Heal the targets of |cFF2959D3|Hspell:1241501|h[Focal Blast]|h|r. Interrupt |cFF2959D3|Hspell:1240682|h[Arcane Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Arcane Bolt", "Arcane Anomaly hurls a magical bolt at a player, inflicting Arcane damage.", 1, 0, 1240682, "spell_arcane_starfire", nil },
        { 2, "Focal Blast", "Channels energy forward dealing damage to any targets caught within the blast.", 1, 0, 1241501, "ability_mage_arcanesurge", nil },
    },
}
J.CityofDalaran["Arcanic Enigma"] = {
    overview = "The Arcanic Enigma |cFF2959D3|Hspell:1224125|h[Silence]|h|rs casters and summons Manalings.",
    roles = {
        tank = { "Pick up the Manalings." },
        healer = { "Stay out of |cFF2959D3|Hspell:1224125|h[Silence]|h|r range when you can." },
        dps = { "Kill the Manalings quickly." },
    },
    overviewTree = {
        { 1, "Arcanic Enigma", "Pick up the Manalings. Stay out of |cFF2959D3|Hspell:1224125|h[Silence]|h|r range when you can. Kill the Manalings quickly.", 0, 0, nil, nil, nil },
        { 2, "Silence", "Arcanic Enigma silences a player, preventing it from casting spells for 10 sec.", 1, 0, 1224125, "spell_holy_silence", nil },
        { 2, "Manamorph", "Arcanic Enigma transforms a player into an animal, forcing them to wander around for up to 8 sec. While wandering, the polymorph cannot attack or cast spells.", 1, 0, 1240869, "spell_nature_wispsplode", nil },
        { 2, "Summon Manaling", "", 1, 0, 1304455, "spell_holy_mindsooth", nil },
    },
}
J.CityofDalaran["Unstable Sentinel"] = {
    overview = "The Unstable Sentinel cleaves with |cFF2959D3|Hspell:16169|h[Arcing Smash]|h|r and blasts the group with |cFF2959D3|Hspell:1241325|h[Arcane Explosion]|h|r.",
    roles = {
        tank = { "Face the Sentinel away from the group." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:1241325|h[Arcane Explosion]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:1241325|h[Arcane Explosion]|h|r range." },
    },
    overviewTree = {
        { 1, "Unstable Sentinel", "Face the Sentinel away from the group. Heal everyone hit by |cFF2959D3|Hspell:1241325|h[Arcane Explosion]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:1241325|h[Arcane Explosion]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Malfunction", "A malfunction has occurred. Every 2s arcane energy is released dealing damage to players in a nearby area.", 1, 0, 1241329, "spell_arcane_blast", nil },
        { 2, "Arcing Smash", "Unstable Sentinel lashes out in a vicious arc, inflicting normal damage plus 5 to players in a cone in front of him.", 1, 0, 16169, "ability_warrior_cleave", nil },
        { 2, "Arcane Explosion", "Unstable Sentinel sends out a blast wave of magic, inflicting 15 Arcane damage to nearby players.", 1, 0, 1241325, "spell_nature_wispsplode", nil },
    },
}
J.CityofDalaran["Mana Devourer"] = {
    overview = "The Mana Devourer |cFF2959D3|Hspell:1240750|h[Debilitate]|h|rs its target and drains life with |cFF2959D3|Hspell:1240738|h[Drain Vitality]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:1240750|h[Debilitate]|h|r weakens you; use cooldowns if needed." },
        healer = { "Heal the target of |cFF2959D3|Hspell:1240738|h[Drain Vitality]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:1240738|h[Drain Vitality]|h|r." },
    },
    overviewTree = {
        { 1, "Mana Devourer", "|cFF2959D3|Hspell:1240750|h[Debilitate]|h|r weakens you; use cooldowns if needed. Heal the target of |cFF2959D3|Hspell:1240738|h[Drain Vitality]|h|r. Interrupt |cFF2959D3|Hspell:1240738|h[Drain Vitality]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Debilitate", "Mana Devourer hits a player with a bolt of draining arcane power that siphons up to 200 mana.", 1, 0, 1240750, "spell_shadow_chilltouch", nil },
        { 2, "Drain Vitality", "Mana Devourer drains the vitality of the target, causing 24 to 26 Arcane damage and an additional 33 to 37 Arcane damage over 10 sec.", 1, 0, 1240738, "ability_druid_twilightswrath", nil },
    },
}
J.CityofDalaran["Fel Ancient"] = {
    overview = "The Fel Ancient roots players with |cFF2959D3|Hspell:1240688|h[Entangle]|h|r and |cFF2959D3|Hspell:1240687|h[Trample]|h|rs anyone near it.",
    roles = {
        tank = { "Hold the Fel Ancient in place." },
        healer = { "Heal players caught in |cFF2959D3|Hspell:1240688|h[Entangle]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:1240687|h[Trample]|h|r range." },
    },
    overviewTree = {
        { 1, "Fel Ancient", "Hold the Fel Ancient in place. Heal players caught in |cFF2959D3|Hspell:1240688|h[Entangle]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:1240687|h[Trample]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Fel Timbers", "The Fel Ancient sends noxious vines toward a player, inflicting 24 to 26 Nature damage to players within 5 yds and creating poisonous fumes at the location that deal 10 to 11 Nature damage every 1 sec for 10 sec.", 1, 0, 1240692, "ability_smash", nil },
        { 2, "Entangle", "Fel Ancient entangles nearby players in roots, inflicting Nature damage every 3 sec. and immobilizing them for up to 6 sec.", 1, 0, 1240688, "spell_nature_stranglevines", nil },
        { 2, "Trample", "Fel Ancient inflicts normal damage plus 15 to nearby players.", 1, 0, 1240687, "spell_nature_natureswrath", nil },
    },
}
J.CityofDalaran["Lyn the Ignored"] = {
    overview = "Lyn the Ignored curses players with |cFF2959D3|Hspell:1304473|h[Curse of Thorns]|h|r and raises the dead.",
    roles = {
        tank = { "Pick up the undead raised by |cFF2959D3|Hspell:1303266|h[Raise Dead]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:1304473|h[Curse of Thorns]|h|r." },
        dps = { "Kill the raised undead, then focus Lyn." },
    },
    overviewTree = {
        { 1, "Lyn the Ignored", "Pick up the undead raised by |cFF2959D3|Hspell:1303266|h[Raise Dead]|h|r. Remove |cFF2959D3|Hspell:1304473|h[Curse of Thorns]|h|r. Kill the raised undead, then focus Lyn.", 0, 0, nil, nil, nil },
        { 2, "Curse of Thorns", "Lyn the Ignored curses a player for 3 min, giving it 50% chance to take 19 to 41 damage on attack.", 1, 0, 1304473, "spell_shadow_antishadow", nil },
        { 2, "Raise Dead", "", 1, 0, 1303266, "spell_shadow_raisedead", nil },
    },
}
J.CityofDalaran["Shade of the Archmage"] = {
    overview = "The Shade of the Archmage polymorphs the group with |cFF2959D3|Hspell:1303598|h[Mass Polymorph]|h|r, blasts them with |cFF2959D3|Hspell:1304398|h[Arcane Explosion]|h|r and restores mana with |cFF2959D3|Hspell:1303599|h[Evocation]|h|r.",
    roles = {
        tank = { "Keep the Shade in place so your group can interrupt it." },
        healer = { "Dispel |cFF2959D3|Hspell:1303598|h[Mass Polymorph]|h|r and |cFF2959D3|Hspell:1303350|h[Slow]|h|r." },
        dps = { "Burn the Shade during |cFF2959D3|Hspell:1303599|h[Evocation]|h|r.", "Interrupt |cFF2959D3|Hspell:1241506|h[Arcane Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Shade of the Archmage", "Keep the Shade in place so your group can interrupt it. Dispel |cFF2959D3|Hspell:1303598|h[Mass Polymorph]|h|r and |cFF2959D3|Hspell:1303350|h[Slow]|h|r. Burn the Shade during |cFF2959D3|Hspell:1303599|h[Evocation]|h|r. Interrupt |cFF2959D3|Hspell:1241506|h[Arcane Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Bounding Mana", "Launches a mana infused orb toward a random player that travels out and returns to its origin. Players hit are inflicted with 285 to 315 Arcane damage.", 1, 0, 1241515, "ability_mage_netherwindpresence", nil },
        { 2, "Mass Polymorph", "Shade of the Archmage transforms nearby players into an animal, forcing them to wander around for up to 8 sec. While wandering, they cannot attack or cast spells.", 1, 0, 1303598, "spell_nature_doublepolymorph2", nil },
        { 2, "Arcane Explosion", "Shade of the Archmage sends out a blast wave of magic, inflicting 9 to 11 Arcane damage to nearby players.", 1, 0, 1304398, "spell_nature_wispsplode", nil },
        { 2, "Arcane Bolt", "Shade of the Archmage inflicts 15 to 19 Arcane damage to a player.", 1, 0, 1241506, "spell_nature_starfall", nil },
        { 2, "Slow", "Shade of the Archmage increases the time between nearby players' attacks by 30% and slows their movement and casting speed by 70% for 3 sec.", 1, 0, 1303350, "spell_nature_slow", nil },
        { 2, "Evocation", "While channeling this spell, their mana regenerates at an accelerated rate.", 1, 0, 1303599, "spell_nature_purge", nil },
    },
}

J.ScarletMonastery = J.ScarletMonastery or {}
J.ScarletMonastery["Interrogator Vishas"] = {
    overview = "Interrogator Vishas burns his target with |cFF2959D3|Hspell:9034|h[Immolate]|h|r.",
    roles = {
        tank = { "Hold Vishas's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:9034|h[Immolate]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9034|h[Immolate]|h|r." },
    },
    overviewTree = {
        { 1, "Interrogator Vishas", "Hold Vishas's attention. Dispel |cFF2959D3|Hspell:9034|h[Immolate]|h|r. Interrupt |cFF2959D3|Hspell:9034|h[Immolate]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Immolate", "Interrogator Vishas burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec.", 1, 0, 9034, "spell_fire_immolation", nil },
    },
}
J.ScarletMonastery["Bloodmage Thalnos"] = {
    overview = "Bloodmage Thalnos casts |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r and |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r and blasts nearby players with |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r.",
    roles = {
        tank = { "Hold Thalnos's attention; he may target others with spells." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r and |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r, and move out of |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r." },
    },
    overviewTree = {
        { 1, "Bloodmage Thalnos", "Hold Thalnos's attention; he may target others with spells. Heal everyone hit by |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r. Interrupt |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r and |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r, and move out of |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Shadow Bolt", "Bloodmage Thalnos hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1, 0, 9613, "spell_shadow_shadowbolt", nil },
        { 2, "Flame Spike", "Bloodmage Thalnos calls down a pillar of flame, burning all players in a selected area for 93 to 107 Fire damage and an additional 50 damage every 3 sec. for 9 sec.", 1, 0, 8814, "spell_fire_selfdestruct", nil },
        { 2, "Fire Nova", "Bloodmage Thalnos inflicts Fire damage to nearby players.", 1, 0, 12470, "spell_fire_sealoffire", nil },
    },
}
J.ScarletMonastery["Azshir the Sleepless (Rare)"] = {
    overview = "Azshir the Sleepless fears players with |cFF2959D3|Hspell:7399|h[Terrify]|h|r and drains souls with |cFF2959D3|Hspell:9373|h[Soul Siphon]|h|r.",
    roles = {
        tank = { "Taunt Azshir back after |cFF2959D3|Hspell:7399|h[Terrify]|h|r." },
        healer = { "Heal the target of |cFF2959D3|Hspell:9373|h[Soul Siphon]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9373|h[Soul Siphon]|h|r." },
    },
    overviewTree = {
        { 1, "Azshir the Sleepless (Rare)", "Taunt Azshir back after |cFF2959D3|Hspell:7399|h[Terrify]|h|r. Heal the target of |cFF2959D3|Hspell:9373|h[Soul Siphon]|h|r. Interrupt |cFF2959D3|Hspell:9373|h[Soul Siphon]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Call of the Grave", "Azshir the Sleepless inflicts 10 Shadow damage to a player after 60 sec.", 1, 0, 5137, "spell_shadow_chilltouch", nil },
        { 2, "Terrify", "Terrifies a player, causing them to flee in fear for 4 sec. Only 1 target can be terrified at a time.", 1, 0, 7399, "ability_physical_taunt", nil },
        { 2, "Soul Siphon", "Azshir the Sleepless drains 2 health every 2 sec. from a player and their nearest ally, healing himself for up to twice the amount of health stolen. Lasts 12 sec.", 1, 0, 9373, "spell_shadow_lifedrain02", nil },
    },
}
J.ScarletMonastery["Fallen Champion (Rare)"] = {
    overview = "The Fallen Champion cleaves the group from |cFF2959D3|Hspell:7366|h[Berserker Stance]|h|r.",
    roles = {
        tank = { "Face the Champion away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r." },
        healer = { "Keep the tank healed; |cFF2959D3|Hspell:7366|h[Berserker Stance]|h|r increases his damage." },
        dps = { "Attack from behind." },
    },
    overviewTree = {
        { 1, "Fallen Champion (Rare)", "Face the Champion away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r. Keep the tank healed; |cFF2959D3|Hspell:7366|h[Berserker Stance]|h|r increases his damage. Attack from behind.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "Fallen Champion inflicts weapon damage plus 10 to a player and their nearest ally.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Berserker Stance", "Fallen Champion assumes an aggressive stance that generates rage when the warrior strikes an opponent. Lasts 4 min.", 1, 0, 7366, "ability_racial_avatar", nil },
    },
}
J.ScarletMonastery["Ironspine (Rare)"] = {
    overview = "Ironspine weakens players with |cFF2959D3|Hspell:21007|h[Curse of Weakness]|h|r and fills the area with |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r.",
    roles = {
        tank = { "Move Ironspine out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:21007|h[Curse of Weakness]|h|r and cure poison." },
        dps = { "Stay out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r." },
    },
    overviewTree = {
        { 1, "Ironspine (Rare)", "Move Ironspine out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r. Remove |cFF2959D3|Hspell:21007|h[Curse of Weakness]|h|r and cure poison. Stay out of |cFF2959D3|Hspell:3815|h[Poison Cloud]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Curse of Weakness", "Ironspine reduces the Physical damage dealt by nearby players by 1 for 2 min. Only one curse per warlock can be active on any one target.", 1, 0, 21007, "spell_shadow_curseofmannoroth", nil },
        { 2, "Poison Cloud", "Ironspine inflicts 50 Nature damage to nearby players every 5 sec. for 45 sec.", 1, 0, 3815, "spell_nature_regenerate", nil },
    },
}
J.ScarletMonastery["Houndmaster Loksey"] = {
    overview = "Houndmaster Loksey fights alongside his hounds, using |cFF2959D3|Hspell:11549|h[Battle Shout]|h|r and |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r.",
    roles = {
        tank = { "Pick up the hounds as well as Loksey." },
        healer = { "Expect heavier damage on the tank during |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r." },
        dps = { "Kill the hounds first, then Loksey." },
    },
    overviewTree = {
        { 1, "Houndmaster Loksey", "Pick up the hounds as well as Loksey. Expect heavier damage on the tank during |cFF2959D3|Hspell:6742|h[Bloodlust]|h|r. Kill the hounds first, then Loksey.", 0, 0, nil, nil, nil },
        { 2, "Battle Shout", "Houndmaster Loksey shouts, increasing the melee attack power of all party or raid members within 20 yards by 56. Lasts 3 min.", 1, 0, 11549, "ability_warrior_battleshout", nil },
        { 2, "Bloodlust", "Houndmaster Loksey increases an ally's attack speed by 30% for 30 sec.", 1, 0, 6742, "spell_nature_bloodlust", nil },
    },
}
J.ScarletMonastery["Arcanist Doan"] = {
    overview = "Arcanist Doan shields himself with |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r and then unleashes a powerful |cFF2959D3|Hspell:9435|h[Detonation]|h|r.",
    roles = {
        tank = { "Move away from Doan when he casts |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r." },
        healer = { "Everyone should move away from Doan when |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r is up to avoid |cFF2959D3|Hspell:9435|h[Detonation]|h|r." },
        dps = { "Run away from Doan during |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r.", "Interrupt |cFF2959D3|Hspell:13323|h[Polymorph]|h|r." },
    },
    overviewTree = {
        { 1, "Arcanist Doan", "Move away from Doan when he casts |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r. Everyone should move away from Doan when |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r is up to avoid |cFF2959D3|Hspell:9435|h[Detonation]|h|r. Run away from Doan during |cFF2959D3|Hspell:9438|h[Arcane Bubble]|h|r. Interrupt |cFF2959D3|Hspell:13323|h[Polymorph]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Arcane Bubble", "", 1, 0, 9438, "spell_holy_divineintervention", nil },
        { 2, "Arcane Explosion", "Arcanist Doan sends out a blast wave of magic, inflicting 192 Arcane damage to nearby players.", 1, 0, 9433, "spell_nature_wispsplode", nil },
        { 2, "Detonation", "", 1, 0, 9435, "spell_fire_selfdestruct", nil },
        { 2, "Polymorph", "Arcanist Doan transforms a player into a sheep, forcing them to wander around for up to 20 sec. While wandering, the sheep cannot attack or cast spells, but regenerates very quickly. Any damage will transform the target back into its normal form. Only one target can be polymorphed at a time. Only works on beasts, dragons, giants, humanoids, and critters.", 1, 0, 13323, "spell_nature_polymorph", nil },
        { 2, "Silence", "Arcanist Doan silences nearby players, preventing them from casting spells for 10 sec.", 1, 0, 8988, "spell_holy_silence", nil },
    },
}
J.ScarletMonastery["Herod"] = {
    overview = "Herod is the Scarlet Champion. He |cFF2959D3|Hspell:8989|h[Whirlwind]|h|rs through the group, |cFF2959D3|Hspell:22540|h[Cleave]|h|rs and |cFF2959D3|Hspell:8269|h[Enrage]|h|rs at low health.",
    roles = {
        tank = { "Face Herod away from the group and use a cooldown when he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:8989|h[Whirlwind]|h|r." },
        dps = { "Melee should move away during |cFF2959D3|Hspell:8989|h[Whirlwind]|h|r.", "Kill the Scarlet Trainees he calls when he dies." },
    },
    overviewTree = {
        { 1, "Herod", "Face Herod away from the group and use a cooldown when he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs. Heal everyone hit by |cFF2959D3|Hspell:8989|h[Whirlwind]|h|r. Melee should move away during |cFF2959D3|Hspell:8989|h[Whirlwind]|h|r. Kill the Scarlet Trainees he calls when he dies.", 0, 0, nil, nil, nil },
        { 2, "Whirlwind", "Herod attacks nearby players in a whirlwind of steel that lasts 10 sec., inflicting weapon damage plus 0 every 2 sec. Grants himself temporary magic immunity.", 1, 0, 8989, "ability_whirlwind", nil },
        { 2, "Cleave", "Herod inflicts weapon damage plus 20 to a player and their nearest ally.", 1, 0, 22540, "ability_warrior_cleave", nil },
        { 2, "Enrage", "Herod increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min.", 1, 0, 8269, "spell_shadow_unholyfrenzy", nil },
        { 2, "Rushing Charge", "Herod increases his movement speed by 180% for 4 sec. and causes it to inflict an additional 610 damage on its first attack.", 1, 0, 8260, "ability_warstomp", nil },
    },
}
J.ScarletMonastery["High Inquisitor Fairbanks"] = {
    overview = "High Inquisitor Fairbanks heals himself, shields himself and fears the group.",
    roles = {
        tank = { "Hold Fairbanks's attention and taunt him back after |cFF2959D3|Hspell:12096|h[Fear]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:8282|h[Curse of Blood]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and dispel |cFF2959D3|Hspell:11647|h[Power Word: Shield]|h|r." },
    },
    overviewTree = {
        { 1, "High Inquisitor Fairbanks", "Hold Fairbanks's attention and taunt him back after |cFF2959D3|Hspell:12096|h[Fear]|h|r. Remove |cFF2959D3|Hspell:8282|h[Curse of Blood]|h|r. Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and dispel |cFF2959D3|Hspell:11647|h[Power Word: Shield]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Curse of Blood", "High Inquisitor Fairbanks increases the Physical damage taken by a player by 1 for 10 min.", 1, 0, 8282, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Heal", "High Inquisitor Fairbanks calls upon Holy magic to heal an ally.", 1, 0, 12039, "spell_holy_heal", nil },
        { 2, "Power Word: Shield", "High Inquisitor Fairbanks wraps himself in a shield that lasts up to 30 sec., absorbing a maximum of 781 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks.", 1, 0, 11647, "spell_holy_powerwordshield", nil },
        { 2, "Sleep", "High Inquisitor Fairbanks puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them.", 1, 0, 8399, "spell_nature_sleep", nil },
        { 2, "Fear", "High Inquisitor Fairbanks strikes fear in a player, causing them to flee in terror for up to 8 sec. Only 1 target can be feared at a time.", 1, 0, 12096, "spell_shadow_possession", nil },
    },
}
J.ScarletMonastery["High Inquisitor Whitemane"] = {
    overview = "Scarlet Commander Mograine fights first. When he falls, Whitemane enters, puts the group to sleep with |cFF2959D3|Hspell:9256|h[Deep Sleep]|h|r and raises Mograine with |cFF2959D3|Hspell:9232|h[Scarlet Resurrection]|h|r.",
    roles = {
        tank = { "Pick up Whitemane when she enters, then pick up Mograine when she resurrects him." },
        healer = { "Expect everyone to be put to sleep by |cFF2959D3|Hspell:9256|h[Deep Sleep]|h|r; heal the group back up afterward." },
        dps = { "Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r on Whitemane.", "Kill both quickly after |cFF2959D3|Hspell:9232|h[Scarlet Resurrection]|h|r." },
    },
    overviewTree = {
        { 1, "Scarlet Commander Mograine", "Mograine fights alone at first. When he falls, Whitemane enters the fight, puts the group to sleep and resurrects him. Pick him up again as soon as the group wakes.", 0, 0, nil, nil, 2042 },
        { 2, "Retribution Aura", "Scarlet Commander Mograine causes 3 Holy damage to any creature that strikes a nearby party member. Players may only have one aura on them per paladin at any one time. The aura lasts until cancelled.", 1, 0, 8990, "spell_holy_auraoflight", nil },
        { 2, "Hammer of Justice", "Scarlet Commander Mograine stuns the target for 3 sec.", 1, 0, 853, "spell_holy_sealofmight", nil },
        { 2, "Crusader Strike", "Scarlet Commander Mograine inflicts 50 damage to a player and increases the Holy damage it takes by 20 per Crusader Strike. Can be applied up to 5 times. Lasts 30 sec.", 1, 0, 14518, "spell_holy_holysmite", nil },
        { 2, "Divine Shield", "Scarlet Commander Mograine protects himself from all damage and spells for 10 sec, but reduces all damage them deal by 50%. Applies Forbearance for 1 min. Cannot be cast while Forbearance is active.", 1, 0, 642, "spell_holy_divineintervention", nil },
        { 1, "High Inquisitor Whitemane", "Whitemane joins when Mograine dies. Kill her first once she has resurrected him, and interrupt her Heal.", 0, 0, nil, nil, 2043 },
        { 2, "Holy Smite", "High Inquisitor Whitemane smites a player, inflicting Holy damage.", 1, 0, 9481, "spell_holy_holysmite", nil },
        { 2, "Heal", "High Inquisitor Whitemane calls upon Holy magic to heal an ally.", 1, 0, 12039, "spell_holy_heal", nil },
        { 2, "Deep Sleep", "When Mograine falls, Whitemane enters the fight and puts all nearby players to sleep. High Inquisitor Whitemane puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them.", 1, 0, 9256, "spell_nature_sleep", nil },
        { 2, "Scarlet Resurrection", "While the group sleeps, Whitemane resurrects Scarlet Commander Mograine, who returns to the fight at full strength.", 2, 32, 9232, "spell_holy_resurrection", nil },
        { 2, "Power Word: Shield", "High Inquisitor Whitemane wraps an ally in a shield that lasts up to 30 sec., absorbing a maximum of 206 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks.", 1, 0, 22187, "spell_holy_powerwordshield", nil },
    },
}

J.RazorfenDowns = J.RazorfenDowns or {}
J.RazorfenDowns["Tuten'kash"] = {
    overview = "Tuten'kash curses players with |cFF2959D3|Hspell:12255|h[Curse of Tuten'kash]|h|r, webs them with |cFF2959D3|Hspell:12252|h[Web Spray]|h|r and poisons them with |cFF2959D3|Hspell:12251|h[Virulent Poison]|h|r.",
    roles = {
        tank = { "Hold Tuten'kash in place; |cFF2959D3|Hspell:12252|h[Web Spray]|h|r can root you." },
        healer = { "Remove |cFF2959D3|Hspell:12255|h[Curse of Tuten'kash]|h|r and cure |cFF2959D3|Hspell:12251|h[Virulent Poison]|h|r." },
        dps = { "Burn Tuten'kash quickly." },
    },
    overviewTree = {
        { 1, "Tuten'kash", "Hold Tuten'kash in place; |cFF2959D3|Hspell:12252|h[Web Spray]|h|r can root you. Remove |cFF2959D3|Hspell:12255|h[Curse of Tuten'kash]|h|r and cure |cFF2959D3|Hspell:12251|h[Virulent Poison]|h|r. Burn Tuten'kash quickly.", 0, 0, nil, nil, nil },
        { 2, "Curse of Tuten'kash", "Tuten'kash reduces the casting speed of nearby players by 15%, and increases the time between their attacks by 18%. Lasts 15 min.", 1, 0, 12255, "spell_nature_drowsy", nil },
        { 2, "Web Spray", "Tuten'kash immobilizes players in a cone in front of him for 10 sec.", 1, 0, 12252, "ability_ensnare", nil },
        { 2, "Virulent Poison", "", 1, 0, 12251, "spell_nature_corrosivebreath", nil },
    },
}
J.RazorfenDowns["Plaguemaw the Rotting"] = {
    overview = "Plaguemaw slows players with |cFF2959D3|Hspell:12946|h[Putrid Stench]|h|r and weakens them with |cFF2959D3|Hspell:11442|h[Withered Touch]|h|r.",
    roles = {
        tank = { "Hold Plaguemaw's attention." },
        healer = { "Cure disease from |cFF2959D3|Hspell:11442|h[Withered Touch]|h|r." },
        dps = { "Attack from behind Plaguemaw." },
    },
    overviewTree = {
        { 1, "Plaguemaw the Rotting", "Hold Plaguemaw's attention. Cure disease from |cFF2959D3|Hspell:11442|h[Withered Touch]|h|r. Attack from behind Plaguemaw.", 0, 0, nil, nil, nil },
        { 2, "Putrid Stench", "Plaguemaw the Rotting reduces nearby players' Strength by 50 and Agility by 50 for 10 sec., as well as preventing them from casting spells.", 1, 0, 12946, "spell_shadow_callofbone", nil },
        { 2, "Withered Touch", "Diseases a player, inflicting 2 Shadow damage every 10 sec. and draining 2 mana every 10 sec., transferring it to himself. Lasts 3 min.", 1, 0, 11442, "spell_shadow_creepingplague", nil },
    },
}
J.RazorfenDowns["Mordresh Fire Eye"] = {
    overview = "Mordresh Fire Eye casts |cFF2959D3|Hspell:12466|h[Fireball]|h|r and blasts nearby players with |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r.",
    roles = {
        tank = { "Hold Mordresh's attention." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12466|h[Fireball]|h|r.", "Ranged attackers stay out of |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r range." },
    },
    overviewTree = {
        { 1, "Mordresh Fire Eye", "Hold Mordresh's attention. Heal everyone hit by |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r. Interrupt |cFF2959D3|Hspell:12466|h[Fireball]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:12470|h[Fire Nova]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Fire Nova", "Mordresh Fire Eye inflicts Fire damage to nearby players.", 1, 0, 12470, "spell_fire_sealoffire", nil },
        { 2, "Fireball", "Mordresh Fire Eye inflicts Fire damage to a player.", 1, 0, 12466, "spell_fire_flamebolt", nil },
    },
}
J.RazorfenDowns["Ragglesnout"] = {
    overview = "Ragglesnout is a rare quilboar who mind controls players with |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r and heals himself.",
    roles = {
        tank = { "Keep Ragglesnout's attention; he may turn an ally against you." },
        healer = { "Dispel |cFF2959D3|Hspell:10892|h[Shadow Word: Pain]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r." },
    },
    overviewTree = {
        { 1, "Ragglesnout", "Keep Ragglesnout's attention; he may turn an ally against you. Dispel |cFF2959D3|Hspell:10892|h[Shadow Word: Pain]|h|r. Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Dominate Mind", "Ragglesnout takes control of a humanoid player up to level 25 for 10 sec., but increases the time between its attacks by 100%.", 1, 0, 7645, "spell_shadow_shadowworddominate", nil },
        { 2, "Shadow Word: Pain", "A word of darkness that causes 426 Shadow damage over 18 sec.", 1, 0, 10892, "spell_shadow_shadowwordpain", nil },
        { 2, "Shadow Bolt", "Ragglesnout sends a shadowy bolt at the player, causing 140 to 156 Shadow damage.", 1, 0, 11659, "spell_shadow_shadowbolt", nil },
        { 2, "Heal", "Ragglesnout calls upon Holy magic to heal an ally.", 1, 0, 12039, "spell_holy_heal", nil },
    },
}
J.RazorfenDowns["Glutton"] = {
    overview = "Glutton spreads disease with |cFF2959D3|Hspell:12627|h[Disease Cloud]|h|r and |cFF2959D3|Hspell:12795|h[Enrage]|h|rs at low health.",
    roles = {
        tank = { "Use a cooldown when Glutton |cFF2959D3|Hspell:12795|h[Enrage]|h|rs." },
        healer = { "Cure disease from |cFF2959D3|Hspell:12627|h[Disease Cloud]|h|r." },
        dps = { "Burn Glutton quickly once he |cFF2959D3|Hspell:12795|h[Enrage]|h|rs." },
    },
    overviewTree = {
        { 1, "Glutton", "Use a cooldown when Glutton |cFF2959D3|Hspell:12795|h[Enrage]|h|rs. Cure disease from |cFF2959D3|Hspell:12627|h[Disease Cloud]|h|r. Burn Glutton quickly once he |cFF2959D3|Hspell:12795|h[Enrage]|h|rs.", 0, 0, nil, nil, nil },
        { 2, "Disease Cloud", "A cloud of noxious gas inflicts 105 Nature damage every 3 sec to players within 5 yards.", 1, 0, 12627, "spell_nature_abolishmagic", nil },
        { 2, "Enrage", "", 1, 0, 12795, "spell_shadow_unholyfrenzy", nil },
    },
}
J.RazorfenDowns["Amnennar the Coldbringer"] = {
    overview = "Amnennar the Coldbringer roots the group with |cFF2959D3|Hspell:15531|h[Frost Nova]|h|r, casts |cFF2959D3|Hspell:15530|h[Frostbolt]|h|r and calls Frost Spectres. He also casts |cFF2959D3|Hspell:13009|h[Amnennar's Wrath]|h|r.",
    roles = {
        tank = { "Pick up the Frost Spectres as they appear." },
        healer = { "Heal through |cFF2959D3|Hspell:13009|h[Amnennar's Wrath]|h|r and dispel |cFF2959D3|Hspell:15531|h[Frost Nova]|h|r." },
        dps = { "Kill the Frost Spectres, then return to Amnennar.", "Interrupt |cFF2959D3|Hspell:15530|h[Frostbolt]|h|r." },
    },
    overviewTree = {
        { 1, "Amnennar the Coldbringer", "Pick up the Frost Spectres as they appear. Heal through |cFF2959D3|Hspell:13009|h[Amnennar's Wrath]|h|r and dispel |cFF2959D3|Hspell:15531|h[Frost Nova]|h|r. Kill the Frost Spectres, then return to Amnennar. Interrupt |cFF2959D3|Hspell:15530|h[Frostbolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Amnennar's Wrath", "Amnennar the Coldbringer knocks a player back.", 1, 0, 13009, "ability_kick", nil },
        { 2, "Summon Frost Spectres", "", 1, 0, 12642, "spell_shadow_summonvoidwalker", nil },
        { 2, "Frost Nova", "Amnennar the Coldbringer inflicts Frost damage to nearby players, immobilizing them for up to 8 sec.", 1, 0, 15531, "spell_frost_frostnova", nil },
        { 2, "Frostbolt", "Amnennar the Coldbringer inflicts Frost damage to a player and reduces its movement speed for 4 sec.", 1, 0, 15530, "spell_frost_frostbolt02", nil },
    },
}

J.Uldaman = J.Uldaman or {}
J.Uldaman["Revelosh"] = {
    overview = "Revelosh is a stone giant who casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r and |cFF2959D3|Hspell:16033|h[Chain Lightning]|h|r.",
    roles = {
        tank = { "Hold Revelosh's attention." },
        healer = { "Spread out from other players to reduce |cFF2959D3|Hspell:16033|h[Chain Lightning]|h|r damage." },
        dps = { "Interrupt |cFF2959D3|Hspell:16033|h[Chain Lightning]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Revelosh", "Hold Revelosh's attention. Spread out from other players to reduce |cFF2959D3|Hspell:16033|h[Chain Lightning]|h|r damage. Interrupt |cFF2959D3|Hspell:16033|h[Chain Lightning]|h|r and |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Chain Lightning", "Revelosh strikes his target with a lightning bolt that arcs to nearby players, inflicting Nature damage to 3 targets.", 1, 64, 16033, "spell_nature_chainlightning", nil },
        { 2, "Lightning Bolt", "Revelosh blasts his current target with lightning, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
    },
    sections = {
        { 2, "Chain Lightning", "Revelosh strikes his target with a lightning bolt that arcs to nearby players, inflicting Nature damage to 3 targets.", 0, 64, 16033, "spell_nature_chainlightning", nil },
        { 2, "Lightning Bolt", "Revelosh blasts his current target with lightning, inflicting Nature damage.", 0, 64, 9532, "spell_nature_lightning", nil },
    },
}
J.Uldaman["The Lost Dwarves"] = {
    overview = "Baelog, Eric \"The Swift\" and Olaf fight together. Each dwarf has his own style of combat.",
    roles = {
        tank = { "Gather all three dwarves and face them away from the group." },
        healer = { "Watch for |cFF2959D3|Hspell:6660|h[Shoot]|h|r on ranged players and |cFF2959D3|Hspell:8260|h[Rushing Charge]|h|r on random players." },
        dps = { "Kill Baelog first, then Eric, then Olaf." },
    },
    overviewTree = {
        { 1, "Baelog", "Baelog favors combat, attacking with his sword and bow.\n\nBaelog attacks with his sword and shoots players from range. Crowd control him and kill him last. The Lost Dwarves are friendly to the Alliance.", 0, 0, nil, nil, 5710 },
        { 2, "Strike", "Baelog strikes his current target, inflicting Physical damage.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shoot", "Baelog shoots a player, inflicting Physical damage.", 1, 0, nil, "ability_marksmanship", nil },
        { 1, "Eric \"The Swift\"", "Eric favors speed, charging head-first into battle.\n\nEric charges random players, so the tank cannot hold him for long. Kill Eric first.", 0, 0, nil, nil, 5708 },
        { 2, "Rushing Charge", "Eric \"The Swift\" charges towards a player, increasing the damage of his next attack.", 1, 0, nil, "ability_warstomp", nil },
        { 1, "Olaf", "Olaf favors defense, blocking with his shield.\n\nOlaf defends with his shield and stuns his target with Shield Slam. Kill him after Eric.", 0, 0, nil, nil, 5709 },
        { 2, "Shield Slam", "Olaf slams his target, inflicting Physical damage and stunning them for 2 sec.", 1, 0, 8242, "ability_warrior_shieldbash", nil },
    },
    stages = {
        { "Baelog", "Baelog favors combat, attacking with his sword and bow.", 0 },
        { "Eric \"The Swift\"", "Eric favors speed, charging head-first into battle.", 0 },
        { "Olaf", "Olaf favors defense, blocking with his shield.", 0 },
    },
    sections = {
        { 1, "Baelog", "Baelog favors combat, attacking with his sword and bow.", 0, 0, nil, nil, 5710 },
        { 2, "Strike", "Baelog strikes his current target, inflicting Physical damage.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shoot", "Baelog shoots a player, inflicting Physical damage.", 1, 0, nil, "ability_marksmanship", nil },
        { 1, "Eric \"The Swift\"", "Eric favors speed, charging head-first into battle.", 0, 0, nil, nil, 5708 },
        { 2, "Rushing Charge", "Eric \"The Swift\" charges towards a player, increasing the damage of his next attack.", 1, 0, nil, "ability_warstomp", nil },
        { 1, "Olaf", "Olaf favors defense, blocking with his shield.", 0, 0, nil, nil, 5709 },
        { 2, "Shield Slam", "Olaf slams his target, inflicting Physical damage and stunning them for 2 sec.", 1, 0, 8242, "ability_warrior_shieldbash", nil },
    },
}
J.Uldaman["Ironaya"] = {
    overview = "Ironaya is a stone keeper who cleaves with |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r and throws her target with |cFF2959D3|Hspell:18670|h[Knock Away]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:18670|h[Knock Away]|h|r does not throw you far." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:45|h[War Stomp]|h|r." },
        dps = { "Stay behind Ironaya to avoid |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r." },
    },
    overviewTree = {
        { 1, "Ironaya", "Fight with your back to a wall so |cFF2959D3|Hspell:18670|h[Knock Away]|h|r does not throw you far. Heal melee players through |cFF2959D3|Hspell:45|h[War Stomp]|h|r. Stay behind Ironaya to avoid |cFF2959D3|Hspell:8374|h[Arcing Smash]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Arcing Smash", "Ironaya lashes out in a vicious arc, inflicting Physical damage to all enemies in front of her.", 1, 0, 8374, "ability_warrior_cleave", nil },
        { 2, "Knock Away", "Ironaya inflicts Physical damage to her current target, knocking them away.", 1, 0, 18670, "inv_gauntlets_05", nil },
        { 2, "War Stomp", "Ironaya stomps, inflicting Physical damage to all enemies within 5 yards and stunning them for 5 sec.", 1, 0, 45, "ability_bullrush", nil },
    },
    sections = {
        { 2, "Arcing Smash", "Ironaya lashes out in a vicious arc, inflicting Physical damage to all enemies in front of her.", 0, 0, 8374, "ability_warrior_cleave", nil },
        { 2, "Knock Away", "Ironaya inflicts Physical damage to her current target, knocking them away.", 0, 0, 18670, "inv_gauntlets_05", nil },
        { 2, "War Stomp", "Ironaya stomps, inflicting Physical damage to all enemies within 5 yards and stunning them for 5 sec.", 0, 0, 45, "ability_bullrush", nil },
    },
}
J.Uldaman["Obsidian Sentinel"] = {
    overview = "The Obsidian Sentinel reflects spells with |cFF2959D3Obsidian Reflection|r and splinters into Obsidian Shards.",
    roles = {
        tank = { "Pick up the Obsidian Shards as they appear." },
        healer = { "Heal through the Shards' damage on the tank." },
        dps = { "Casters should stop casting while |cFF2959D3Obsidian Reflection|r is up.", "Kill the Shards." },
    },
    overviewTree = {
        { 1, "Obsidian Sentinel", "Pick up the Obsidian Shards as they appear. Heal through the Shards' damage on the tank. Casters should stop casting while |cFF2959D3Obsidian Reflection|r is up. Kill the Shards.", 0, 0, nil, nil, nil },
        { 2, "Obsidian Reflection", "Obsidian Sentinel raises a reflective shield, giving it a 20% chance of reflecting the next spell cast at him.", 1, 0, nil, nil, nil },
        { 2, "Splintered Obisian", "Obsidian Sentinel splinters, reducing its damage done by 60 and summoning an Obsidian Shard.", 1, 0, nil, nil, nil },
        { 1, "Obsidian Shard", "", 1, 0, nil, nil, 3731 },
        { 2, "Obsidian Reflection", "Obsidian Shards raise a reflective shield, giving them a 20% chance of reflecting the next spell cast at them.", 2, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Obsidian Reflection", "Obsidian Sentinel raises a reflective shield, giving it a 20% chance of reflecting the next spell cast at him.", 0, 0, nil, nil, nil },
        { 2, "Splintered Obisian", "Obsidian Sentinel splinters, reducing its damage done by 60 and summoning an Obsidian Shard.", 0, 0, nil, nil, nil },
        { 1, "Obsidian Shard", "", 0, 0, nil, nil, 3731 },
        { 2, "Obsidian Reflection", "Obsidian Shards raise a reflective shield, giving them a 20% chance of reflecting the next spell cast at them.", 1, 0, nil, nil, nil },
    },
}
J.Uldaman["Ancient Stone Keeper"] = {
    overview = "The Ancient Stone Keeper summons |cFF2959D3|Hspell:10094|h[Sand Storms]|h|r that move toward players.",
    roles = {
        tank = { "Keep the Stone Keeper in place." },
        healer = { "Move out of the path of |cFF2959D3|Hspell:10094|h[Sand Storms]|h|r." },
        dps = { "Move away from |cFF2959D3|Hspell:10094|h[Sand Storms]|h|r." },
    },
    overviewTree = {
        { 1, "Ancient Stone Keeper", "Keep the Stone Keeper in place. Move out of the path of |cFF2959D3|Hspell:10094|h[Sand Storms]|h|r. Move away from |cFF2959D3|Hspell:10094|h[Sand Storms]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Sand Storms", "Ancient Stone Keeper summons a sand storm that moves towards a player, inflicting physical damage and reducing movement speed of all players within 5 yards.", 1, 0, 10094, "spell_nature_earthbind", nil },
    },
    sections = {
        { 2, "Sand Storms", "Ancient Stone Keeper summons a sand storm that moves towards a player, inflicting physical damage and reducing movement speed of all players within 5 yards.", 0, 0, 10094, "spell_nature_earthbind", nil },
    },
}
J.Uldaman["Galgann Firehammer"] = {
    overview = "Galgann Firehammer blasts nearby players with |cFF2959D3|Hspell:11969|h[Fire Nova]|h|r and burns them with |cFF2959D3|Hspell:3356|h[Flame Lash]|h|r, aided by Shadowforge Geologists.",
    roles = {
        tank = { "Pick up the Shadowforge Geologists." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:11969|h[Fire Nova]|h|r." },
        dps = { "Kill the Geologists first.", "Interrupt |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r." },
    },
    overviewTree = {
        { 1, "Galgann Firehammer", "Pick up the Shadowforge Geologists. Heal everyone hit by |cFF2959D3|Hspell:11969|h[Fire Nova]|h|r. Kill the Geologists first. Interrupt |cFF2959D3|Hspell:8814|h[Flame Spike]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Fire Nova", "Galgann Firehammer inflicts Fire damage to all players within 10 yards.", 1, 0, 11969, "spell_fire_sealoffire", nil },
        { 2, "Flame Lash", "Galgann Firehammer burns a player, inflicting Fire damage and reducing their Fire resistance for 45 sec. This effect stacks up to 3 times.", 1, 0, 3356, "spell_fire_fireball", nil },
        { 2, "Amplify Flames", "Galgann Firehammer increases the damage his current target takes from Fire for 30 sec.", 1, 0, 9482, "spell_fire_fireball", nil },
        { 1, "Shadowforge Geologist", "Shadowforge Geologists guard Galgann Firehammer and assist him in battle.", 1, 0, nil, nil, 6056 },
        { 2, "Flame Spike", "Shadowforge Geologist calls down a pillar of flame, inflicting Fire damage to all players within 5 yards of the targeted area and additional Fire damage every 3 seconds for 9 sec.", 2, 64, nil, "spell_fire_selfdestruct", nil },
        { 2, "Flame Lash", "Shadowforge Geologist burns a player, inflicting Fire damage and reducing their Fire resistance for 45 sec. This effect stacks up to 3 times.", 2, 64, 3356, "spell_fire_fireball", nil },
    },
    sections = {
        { 2, "Fire Nova", "Galgann Firehammer inflicts Fire damage to all players within 10 yards.", 0, 0, 11969, "spell_fire_sealoffire", nil },
        { 2, "Flame Lash", "Galgann Firehammer burns a player, inflicting Fire damage and reducing their Fire resistance for 45 sec. This effect stacks up to 3 times.", 0, 0, 3356, "spell_fire_fireball", nil },
        { 2, "Amplify Flames", "Galgann Firehammer increases the damage his current target takes from Fire for 30 sec.", 0, 0, 9482, "spell_fire_fireball", nil },
        { 1, "Shadowforge Geologist", "Shadowforge Geologists guard Galgann Firehammer and assist him in battle.", 0, 0, nil, nil, 6056 },
        { 2, "Flame Spike", "Shadowforge Geologist calls down a pillar of flame, inflicting Fire damage to all players within 5 yards of the targeted area and additional Fire damage every 3 seconds for 9 sec.", 1, 64, nil, "spell_fire_selfdestruct", nil },
        { 2, "Flame Lash", "Shadowforge Geologist burns a player, inflicting Fire damage and reducing their Fire resistance for 45 sec. This effect stacks up to 3 times.", 1, 64, 3356, "spell_fire_fireball", nil },
    },
}
J.Uldaman["Grimlok"] = {
    overview = "Grimlok casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r and |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r, and fights with his Jadespine Basilisks.",
    roles = {
        tank = { "Pick up the Jadespine Basilisks." },
        healer = { "Dispel |cFF2959D3Crystalline Slumber|r and |cFF2959D3|Hspell:7289|h[Shrink]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r.", "Casters avoid the Basilisks while |cFF2959D3Reflection|r is up." },
    },
    overviewTree = {
        { 1, "Grimlok", "Pick up the Jadespine Basilisks. Dispel |cFF2959D3Crystalline Slumber|r and |cFF2959D3|Hspell:7289|h[Shrink]|h|r. Interrupt |cFF2959D3|Hspell:8292|h[Chain Bolt]|h|r. Casters avoid the Basilisks while |cFF2959D3Reflection|r is up.", 0, 0, nil, nil, nil },
        { 2, "Chain Bolt", "Grimlok strikes his target with a lightning bolt that arcs to nearby players, inflicting Nature damage to 3 targets.", 1, 64, 8292, "spell_nature_chainlightning", nil },
        { 2, "Lightning Bolt", "Grimlok blasts his current target with lightning, inflicting Nature damage.", 1, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Bloodlust", "Grimlok increases one of his ally's attack speed by 30% for 30 sec.", 1, 128, 6742, "spell_nature_bloodlust", nil },
        { 2, "Shrink", "Grimlok shrinks all players within 5 yards, reducing their Strength and Stamina for 2 min.", 1, 320, 7289, "spell_shadow_antishadow", nil },
        { 1, "Jadespine Basilisk", "Grimlok fights with the aid of his pet Jadespine Basilisk.", 1, 0, nil, nil, nil },
        { 2, "Reflection", "Jadespine Basilisk's skin shimmers, giving it a 100% chance to reflect harmful spells back at the caster for 5 sec.", 2, 128, nil, nil, nil },
        { 2, "Crystalline Slumber", "Jadespine Basilisk inflicts Arcane damage to a player and stuns them for 15 sec.", 2, 192, nil, nil, nil },
    },
    sections = {
        { 2, "Chain Bolt", "Grimlok strikes his target with a lightning bolt that arcs to nearby players, inflicting Nature damage to 3 targets.", 0, 64, 8292, "spell_nature_chainlightning", nil },
        { 2, "Lightning Bolt", "Grimlok blasts his current target with lightning, inflicting Nature damage.", 0, 64, 9532, "spell_nature_lightning", nil },
        { 2, "Bloodlust", "Grimlok increases one of his ally's attack speed by 30% for 30 sec.", 0, 128, 6742, "spell_nature_bloodlust", nil },
        { 2, "Shrink", "Grimlok shrinks all players within 5 yards, reducing their Strength and Stamina for 2 min.", 0, 320, 7289, "spell_shadow_antishadow", nil },
        { 1, "Jadespine Basilisk", "Grimlok fights with the aid of his pet Jadespine Basilisk.", 0, 0, nil, nil, nil },
        { 2, "Reflection", "Jadespine Basilisk's skin shimmers, giving it a 100% chance to reflect harmful spells back at the caster for 5 sec.", 1, 128, nil, nil, nil },
        { 2, "Crystalline Slumber", "Jadespine Basilisk inflicts Arcane damage to a player and stuns them for 15 sec.", 1, 192, nil, nil, nil },
    },
}
J.Uldaman["Archaedas"] = {
    overview = "Archaedas awakens Earthen Custodians throughout the fight, then Earthen Guardians at 66% health and Vault Warders at 33% health.",
    roles = {
        tank = { "Pick up each awakened ally; the Vault Warders hit very hard." },
        healer = { "Heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns and the extra damage from adds." },
        dps = { "Kill the Earthen Custodians quickly.", "Save cooldowns for 33% health." },
    },
    overviewTree = {
        { 1, "Archaedas", "Pick up each awakened ally; the Vault Warders hit very hard. Heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns and the extra damage from adds. Kill the Earthen Custodians quickly. Save cooldowns for 33% health.", 0, 0, nil, nil, nil },
        { 2, "Awaken Earthen Dwarf", "Archaedas awakens an Earthen Custodian every 10 seconds to assist him in battle.", 1, 0, nil, nil, nil },
        { 1, "Earthen Custodian", "Earthen Custodians aid Archaedas in battle.", 2, 0, nil, nil, 6025 },
        { 2, "Awaken Earthen Guardian", "When Archaedas reaches 66% health remaining, he awakens the 6 Earthen Guardians.", 1, 0, nil, nil, nil },
        { 1, "Earthen Guardian", "", 2, 0, nil, nil, 6026 },
        { 2, "Whirlwind", "Earthen Guardian whirlwinds, inflicting Physical damage to all enemies within 8 yards.", 3, 0, nil, "ability_whirlwind", nil },
        { 2, "Awaken Vault Warder", "When Archaedas reaches 33% health remaining, he awakens the 2 Vault Warders.", 1, 0, 10258, "spell_nature_earthquake", nil },
        { 1, "Vault Warder", "", 2, 0, nil, nil, 5989 },
        { 2, "Trample", "Vault Warders inflict Physical damage to all enemies within 10 yards.", 3, 0, nil, "spell_nature_natureswrath", nil },
        { 2, "Ground Tremor", "Archaedas shakes the ground, stunning all enemies within 20 yards.", 1, 0, 6524, "spell_nature_earthquake", nil },
    },
    sections = {
        { 2, "Awaken Earthen Dwarf", "Archaedas awakens an Earthen Custodian every 10 seconds to assist him in battle.", 0, 0, nil, nil, nil },
        { 1, "Earthen Custodian", "Earthen Custodians aid Archaedas in battle.", 1, 0, nil, nil, 6025 },
        { 2, "Awaken Earthen Guardian", "When Archaedas reaches 66% health remaining, he awakens the 6 Earthen Guardians.", 0, 0, nil, nil, nil },
        { 1, "Earthen Guardian", "", 1, 0, nil, nil, 6026 },
        { 2, "Whirlwind", "Earthen Guardian whirlwinds, inflicting Physical damage to all enemies within 8 yards.", 2, 0, nil, "ability_whirlwind", nil },
        { 2, "Awaken Vault Warder", "When Archaedas reaches 33% health remaining, he awakens the 2 Vault Warders.", 0, 0, 10258, "spell_nature_earthquake", nil },
        { 1, "Vault Warder", "", 1, 0, nil, nil, 5989 },
        { 2, "Trample", "Vault Warders inflict Physical damage to all enemies within 10 yards.", 2, 0, nil, "spell_nature_natureswrath", nil },
        { 2, "Ground Tremor", "Archaedas shakes the ground, stunning all enemies within 20 yards.", 0, 0, 6524, "spell_nature_earthquake", nil },
    },
}

J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Zul'Alai"] = {
    overview = "Zul'Alai is an undead troll who fights with |cFF2959D3|Hspell:1282504|h[Monstrous Slam]|h|r and |cFF2959D3|Hspell:1282519|h[Rotted Strike]|h|r and refuses to fall with |cFF2959D3|Hspell:1282511|h[Undying Oath]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:1282504|h[Monstrous Slam]|h|r hits hard; use cooldowns as needed." },
        healer = { "Heal through |cFF2959D3|Hspell:1282519|h[Rotted Strike]|h|r on the tank." },
        dps = { "Be ready to finish Zul'Alai off when |cFF2959D3|Hspell:1282511|h[Undying Oath]|h|r triggers." },
    },
    overviewTree = {
        { 1, "Zul'Alai", "|cFF2959D3|Hspell:1282504|h[Monstrous Slam]|h|r hits hard; use cooldowns as needed. Heal through |cFF2959D3|Hspell:1282519|h[Rotted Strike]|h|r on the tank. Be ready to finish Zul'Alai off when |cFF2959D3|Hspell:1282511|h[Undying Oath]|h|r triggers.", 0, 0, nil, nil, nil },
        { 2, "Monstrous Slam", "Zul'Alai inflicts 70 Physical damage to all nearby players, stunning them for 5.2 sec.", 1, 0, 1282504, "ability_smash", nil },
        { 2, "Undying Oath", "Zul'Alai increases attack speed by 30% and heals himself for 3% of maximum health every 5 sec.", 1, 0, 1282511, "achievement_boss_trollgore", nil },
        { 2, "Rotted Strike", "Zul'Alai inflicts 47 to 53 Physical damage to nearby players, increasing the time between their attacks by 40% and slowing their movement by 40% for 10 sec.", 1, 0, 1282519, "inv_weapon_hand_30", nil },
    },
}
J.TheDrownedCity["Zin'aka"] = {
    overview = "Zin'aka |cFF2959D3|Hspell:1290533|h[Thrash]|h|res her target, attacking several times in a row.",
    roles = {
        tank = { "Use cooldowns if |cFF2959D3|Hspell:1290533|h[Thrash]|h|r hits several times in a row." },
        healer = { "Keep the tank topped up." },
        dps = { "Attack from behind Zin'aka." },
    },
    overviewTree = {
        { 1, "Zin'aka", "Use cooldowns if |cFF2959D3|Hspell:1290533|h[Thrash]|h|r hits several times in a row. Keep the tank topped up. Attack from behind Zin'aka.", 0, 0, nil, nil, nil },
        { 2, "Thrash", "Zin'aka gives himself 2 extra attacks.", 1, 0, 1290533, "ability_ghoulfrenzy", nil },
    },
}
J.TheDrownedCity["Deathless Marrow"] = {
    overview = "Three Deathless rise together: a Guardian, a Sorcerer and a Watcher. The Guardian uses |cFF2959D3|Hspell:1283081|h[Shield Slam]|h|r, the Sorcerer casts |cFF2959D3|Hspell:1283086|h[Fireball]|h|r and the Watcher uses |cFF2959D3|Hspell:1283073|h[Charge]|h|r on players.",
    roles = {
        tank = { "Pick up the Deathless Guardian and keep the other two away from the group." },
        healer = { "The Watcher's |cFF2959D3|Hspell:1283073|h[Charge]|h|r hits whoever it targets. Watch for |cFF2959D3|Hspell:1283087|h[Curse of Blood]|h|r on the group." },
        dps = { "Interrupt the Deathless Sorcerer's |cFF2959D3|Hspell:1283086|h[Fireball]|h|r and kill it first." },
    },
    overviewTree = {
        { 1, "Deathless Marrow", "Pick up the Deathless Guardian. Interrupt the Sorcerer's |cFF2959D3|Hspell:1283086|h[Fireball]|h|r and kill it first. Watch for |cFF2959D3|Hspell:1283087|h[Curse of Blood]|h|r on the group.", 0, 0, nil, nil, nil },
        { 2, "Shield Slam", "", 1, 0, 1283081, nil, nil },
        { 2, "Shield Spike", "", 1, 0, 1283083, nil, nil },
        { 2, "Fireball", "", 1, 0, 1283086, nil, nil },
        { 2, "Curse of Blood", "", 1, 0, 1283087, nil, nil },
        { 2, "Charge", "", 1, 0, 1283073, nil, nil },
        { 2, "Strike", "", 1, 0, 1283076, nil, nil },
        { 2, "Poisoned Blood", "", 1, 0, 1283027, nil, nil },
        { 2, "Bloodbolt", "", 1, 0, 1283034, nil, nil },
    },
}
J.TheDrownedCity["Var'Taka"] = {
    overview = "Var'Taka cleaves the group and pulls players with |cFF2959D3|Hspell:1282615|h[Harpoon]|h|r.",
    roles = {
        tank = { "Face Var'Taka away from the group so only you take |cFF2959D3|Hspell:15284|h[Cleave]|h|r." },
        healer = { "Heal the target of |cFF2959D3|Hspell:1282615|h[Harpoon]|h|r." },
        dps = { "Attack from behind Var'Taka." },
    },
    overviewTree = {
        { 1, "Var'Taka", "Face Var'Taka away from the group so only you take |cFF2959D3|Hspell:15284|h[Cleave]|h|r. Heal the target of |cFF2959D3|Hspell:1282615|h[Harpoon]|h|r. Attack from behind Var'Taka.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "Var'Taka inflicts weapon damage plus 10 to a player and their nearest allies, affecting up to 3 targets.", 1, 0, 15284, "ability_warrior_cleave", nil },
        { 2, "Harpoon", "Var'taka throws his harpoon at a random player, inflicting 40 Physical damage and pulling them to his location.", 1, 0, 1282615, "ability_hunter_harpoon", nil },
    },
}

J.Maraudon = J.Maraudon or {}
J.Maraudon["Noxxion"] = {
    overview = "Noxxion poisons the group with |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r and splits into Noxxion Spawns, becoming immune while they live.",
    roles = {
        tank = { "Pick up the Noxxion Spawns when Noxxion splits." },
        healer = { "Cure poison from |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r." },
        dps = { "Kill the Noxxion Spawns quickly so Noxxion becomes vulnerable again." },
    },
    overviewTree = {
        { 1, "Noxxion", "Pick up the Noxxion Spawns when Noxxion splits. Cure poison from |cFF2959D3|Hspell:21687|h[Toxic Volley]|h|r. Kill the Noxxion Spawns quickly so Noxxion becomes vulnerable again.", 0, 0, nil, nil, nil },
        { 2, "Toxic Volley", "Noxxion unleashes a volley of toxin, inflicting Nature damage instantly to all players within 45 yards and additional Nature damage every 3 seconds for 15 sec.", 1, 512, 21687, "spell_nature_corrosivebreath", nil },
        { 2, "Uppercut", "Noxxion uppercuts his current target, inflicting Physical damage and knocking them away.", 1, 0, 10966, "inv_gauntlets_05", nil },
        { 2, "Summon Noxxion Spawn", "Noxxion's body divides into 5 Noxxion Spawn, rendering him unable to fight for up to 20 seconds. Once all 5 Noxxion Spawn are killed, Noxxion regains his original form.", 1, 0, nil, nil, nil },
        { 1, "Noxxion Spawn", "Noxxion Spawn split from Noxxion's main body.", 2, 0, nil, nil, 5492 },
    },
    sections = {
        { 2, "Toxic Volley", "Noxxion unleashes a volley of toxin, inflicting Nature damage instantly to all players within 45 yards and additional Nature damage every 3 seconds for 15 sec.", 0, 512, 21687, "spell_nature_corrosivebreath", nil },
        { 2, "Uppercut", "Noxxion uppercuts his current target, inflicting Physical damage and knocking them away.", 0, 0, 10966, "inv_gauntlets_05", nil },
        { 2, "Summon Noxxion Spawn", "Noxxion's body divides into 5 Noxxion Spawn, rendering him unable to fight for up to 20 seconds. Once all 5 Noxxion Spawn are killed, Noxxion regains his original form.", 0, 0, nil, nil, nil },
        { 1, "Noxxion Spawn", "Noxxion Spawn split from Noxxion's main body.", 1, 0, nil, nil, 5492 },
    },
}
J.Maraudon["Razorlash"] = {
    overview = "Razorlash bleeds its target with |cFF2959D3|Hspell:15976|h[Puncture]|h|r, |cFF2959D3|Hspell:3391|h[Thrash]|h|res and |cFF2959D3|Hspell:11427|h[Cleave]|h|rs.",
    roles = {
        tank = { "Face Razorlash away from the group so only you take |cFF2959D3|Hspell:11427|h[Cleave]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:15976|h[Puncture]|h|r and |cFF2959D3|Hspell:3391|h[Thrash]|h|r on the tank." },
        dps = { "Attack from behind Razorlash." },
    },
    overviewTree = {
        { 1, "Razorlash", "Face Razorlash away from the group so only you take |cFF2959D3|Hspell:11427|h[Cleave]|h|r. Heal through |cFF2959D3|Hspell:15976|h[Puncture]|h|r and |cFF2959D3|Hspell:3391|h[Thrash]|h|r on the tank. Attack from behind Razorlash.", 0, 0, nil, nil, nil },
        { 2, "Puncture", "Razorlash punctures its current target, inflicting Physical damage every 2 seconds for 10 sec.", 1, 0, 15976, "ability_gouge", nil },
        { 2, "Thrash", "Razorlash thrashes its current target, attacking two additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Cleave", "Razorlash cleaves, inflicting Physical damage to its current target and their nearest allies, affecting up to 3 targets.", 1, 0, 11427, "ability_warrior_cleave", nil },
    },
    sections = {
        { 2, "Puncture", "Razorlash punctures its current target, inflicting Physical damage every 2 seconds for 10 sec.", 0, 0, 15976, "ability_gouge", nil },
        { 2, "Thrash", "Razorlash thrashes its current target, attacking two additional times.", 0, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Cleave", "Razorlash cleaves, inflicting Physical damage to its current target and their nearest allies, affecting up to 3 targets.", 0, 0, 11427, "ability_warrior_cleave", nil },
    },
}
J.Maraudon["Tinkerer Gizlock"] = {
    overview = "Tinkerer Gizlock throws |cFF2959D3|Hspell:8858|h[Bomb]|h|rs at random players and blasts them with his |cFF2959D3|Hspell:13183|h[Goblin Dragon Gun]|h|r.",
    roles = {
        tank = { "Hold Gizlock's attention and face him away from the group." },
        healer = { "Heal players hit by |cFF2959D3|Hspell:8858|h[Bomb]|h|r." },
        dps = { "Stay out of the cone in front of Gizlock." },
    },
    overviewTree = {
        { 1, "Tinkerer Gizlock", "Hold Gizlock's attention and face him away from the group. Heal players hit by |cFF2959D3|Hspell:8858|h[Bomb]|h|r. Stay out of the cone in front of Gizlock.", 0, 0, nil, nil, nil },
        { 2, "Bomb", "Tinkerer Gizlock throws a bomb at a random player, inflicting Fire damage to all players within 5 yards.", 1, 0, 8858, "spell_fire_selfdestruct", nil },
        { 2, "Goblin Dragon Gun", "Tinkerer Gizlock fires his Goblin Dragon Gun, inflicting 140 Fire damage to all players in front of him for 8 sec.", 1, 0, 13183, "spell_fire_incinerate", nil },
        { 2, "Flash Bomb", "Tinkerer Gizlock throws a flash bomb, causing all Beasts within 5 yards to flee.", 1, 0, nil, nil, nil },
        { 2, "Shoot", "Tinkerer Gizlock shoots a random player, inflicting Physical damage.", 1, 0, 6660, "ability_marksmanship", nil },
    },
    sections = {
        { 2, "Bomb", "Tinkerer Gizlock throws a bomb at a random player, inflicting Fire damage to all players within 5 yards.", 0, 0, 8858, "spell_fire_selfdestruct", nil },
        { 2, "Goblin Dragon Gun", "Tinkerer Gizlock fires his Goblin Dragon Gun, inflicting 140 Fire damage to all players in front of him for 8 sec.", 0, 0, 13183, "spell_fire_incinerate", nil },
        { 2, "Flash Bomb", "Tinkerer Gizlock throws a flash bomb, causing all Beasts within 5 yards to flee.", 0, 0, nil, nil, nil },
        { 2, "Shoot", "Tinkerer Gizlock shoots a random player, inflicting Physical damage.", 0, 0, 6660, "ability_marksmanship", nil },
    },
}
J.Maraudon["Meshlok the Harvester (Rare)"] = {
    overview = "Meshlok uses |cFF2959D3|Hspell:11876|h[War Stomp]|h|r and |cFF2959D3|Hspell:15501|h[Earth Shock]|h|r.",
    roles = {
        tank = { "Hold Meshlok in place." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range." },
    },
    overviewTree = {
        { 1, "Meshlok the Harvester (Rare)", "Hold Meshlok in place. Heal melee players through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "War Stomp", "Meshlok the Harvester inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec.", 1, 0, 11876, "ability_bullrush", nil },
        { 2, "Earth Shock", "Meshlok the Harvester shocks a player with concussive force, inflicting Nature damage and interrupting the spell being cast for 2 sec.", 1, 0, 15501, "spell_nature_earthshock", nil },
        { 2, "Strike", "Meshlok the Harvester strikes at a player, inflicting increased melee damage.", 1, 0, 13446, "ability_rogue_ambush", nil },
    },
}
J.Maraudon["Lord Vyletongue"] = {
    overview = "Lord Vyletongue fights from range with |cFF2959D3|Hspell:6660|h[Shoot]|h|r and |cFF2959D3|Hspell:14443|h[Multi-Shot]|h|r, |cFF2959D3|Hspell:1953|h[Blink]|h|rs away and stuns players with |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r.",
    roles = {
        tank = { "Follow Vyletongue after |cFF2959D3|Hspell:1953|h[Blink]|h|r and pull him back." },
        healer = { "Heal players stunned by |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r and stay on Vyletongue when he |cFF2959D3|Hspell:1953|h[Blink]|h|rs." },
    },
    overviewTree = {
        { 1, "Lord Vyletongue", "Follow Vyletongue after |cFF2959D3|Hspell:1953|h[Blink]|h|r and pull him back. Heal players stunned by |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r. Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r and stay on Vyletongue when he |cFF2959D3|Hspell:1953|h[Blink]|h|rs.", 0, 0, nil, nil, nil },
        { 2, "Shoot", "Lord Vyletongue shoots a random player, inflicting Physical damage.", 1, 0, nil, "ability_marksmanship", nil },
        { 2, "Multi-Shot", "Lord Vyletongue fires a volley of missiles at a random player, inflicting Arcane damage to them and their nearby allies, affecting up to 5 targets.", 1, 0, 14443, "ability_upgrademoonglaive", nil },
        { 2, "Blink", "Lord Vyletongue teleports 20 yards forward.", 1, 0, 1953, "spell_arcane_blink", nil },
        { 2, "Smoke Bomb", "Lord Vyletongue throws a smoke bomb, stunning all players within 5 yards.", 1, 128, 7964, "ability_hibernation", nil },
    },
    sections = {
        { 2, "Shoot", "Lord Vyletongue shoots a random player, inflicting Physical damage.", 0, 0, nil, "ability_marksmanship", nil },
        { 2, "Multi-Shot", "Lord Vyletongue fires a volley of missiles at a random player, inflicting Arcane damage to them and their nearby allies, affecting up to 5 targets.", 0, 0, 14443, "ability_upgrademoonglaive", nil },
        { 2, "Blink", "Lord Vyletongue teleports 20 yards forward.", 0, 0, 1953, "spell_arcane_blink", nil },
        { 2, "Smoke Bomb", "Lord Vyletongue throws a smoke bomb, stunning all players within 5 yards.", 0, 128, 7964, "ability_hibernation", nil },
    },
}
J.Maraudon["Celebras the Cursed"] = {
    overview = "Celebras the Cursed summons Corrupt Forces of Nature and casts |cFF2959D3|Hspell:21793|h[Twisted Tranquility]|h|r and |cFF2959D3|Hspell:9739|h[Wrath]|h|r.",
    roles = {
        tank = { "Pick up the Corrupt Forces of Nature." },
        healer = { "Heal through |cFF2959D3|Hspell:21793|h[Twisted Tranquility]|h|r damage on the group." },
        dps = { "Kill the Corrupt Forces of Nature.", "Interrupt |cFF2959D3|Hspell:9739|h[Wrath]|h|r and |cFF2959D3|Hspell:12747|h[Entangling Roots]|h|r." },
    },
    overviewTree = {
        { 1, "Celebras the Cursed", "Pick up the Corrupt Forces of Nature. Heal through |cFF2959D3|Hspell:21793|h[Twisted Tranquility]|h|r damage on the group. Kill the Corrupt Forces of Nature. Interrupt |cFF2959D3|Hspell:9739|h[Wrath]|h|r and |cFF2959D3|Hspell:12747|h[Entangling Roots]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Corrupt Force of Nature", "Celebras the Cursed summons 3 Corrupt Forces of Nature to aid him in battle for 1 min.", 1, 0, nil, nil, nil },
        { 1, "Corrupt Force of Nature", "Corrupt Forces of Nature defend Celebras the Cursed in battle.", 2, 0, nil, nil, 9593 },
        { 2, "Twisted Tranquility", "Celebras the Cursed inflicts Nature damage to all players within 45 yards, reducing their movement speed by 70% and increasing the time between their attacks by 300%.", 1, 0, 21793, "spell_nature_tranquility", nil },
        { 2, "Wrath", "Celebras the Cursed hurls a bolt of energy at his current target, inflicting Nature damage.", 1, 64, 9739, "spell_nature_lightning", nil },
        { 2, "Entangling Roots", "Celebras the Cursed entangles his current target, immobilizing them and inflicting Nature damage every 3 seconds for 10 sec.", 1, 64, 12747, "spell_nature_stranglevines", nil },
    },
    sections = {
        { 2, "Corrupt Force of Nature", "Celebras the Cursed summons 3 Corrupt Forces of Nature to aid him in battle for 1 min.", 0, 0, nil, nil, nil },
        { 1, "Corrupt Force of Nature", "Corrupt Forces of Nature defend Celebras the Cursed in battle.", 1, 0, nil, nil, 9593 },
        { 2, "Twisted Tranquility", "Celebras the Cursed inflicts Nature damage to all players within 45 yards, reducing their movement speed by 70% and increasing the time between their attacks by 300%.", 0, 0, 21793, "spell_nature_tranquility", nil },
        { 2, "Wrath", "Celebras the Cursed hurls a bolt of energy at his current target, inflicting Nature damage.", 0, 64, 9739, "spell_nature_lightning", nil },
        { 2, "Entangling Roots", "Celebras the Cursed entangles his current target, immobilizing them and inflicting Nature damage every 3 seconds for 10 sec.", 0, 64, 12747, "spell_nature_stranglevines", nil },
    },
}
J.Maraudon["Landslide"] = {
    overview = "Landslide throws players with |cFF2959D3|Hspell:18670|h[Knock Away]|h|r, |cFF2959D3|Hspell:5568|h[Trample]|h|rs nearby players and stuns the group with |cFF2959D3Landslide|r, summoning Theradrim Shardlings.",
    roles = {
        tank = { "Fight with your back to a wall to avoid |cFF2959D3|Hspell:18670|h[Knock Away]|h|r, and pick up the Shardlings." },
        healer = { "Heal melee players through |cFF2959D3|Hspell:5568|h[Trample]|h|r." },
        dps = { "Kill the Theradrim Shardlings after each |cFF2959D3Landslide|r." },
    },
    overviewTree = {
        { 1, "Landslide", "Fight with your back to a wall to avoid |cFF2959D3|Hspell:18670|h[Knock Away]|h|r, and pick up the Shardlings. Heal melee players through |cFF2959D3|Hspell:5568|h[Trample]|h|r. Kill the Theradrim Shardlings after each |cFF2959D3Landslide|r.", 0, 0, nil, nil, nil },
        { 2, "Knock Away", "Landslide inflicts Physical damage to his current target, knocking them back.", 1, 0, 18670, "inv_gauntlets_05", nil },
        { 2, "Trample", "Landslide tramples all players within 10 yards, inflicting Physical damage.", 1, 0, 5568, "spell_nature_natureswrath", nil },
        { 2, "Landslide", "Landslide stuns all players within 100 yards for 8 sec and summons a Theradrim Shardling every 2 seconds.", 1, 0, nil, nil, nil },
        { 1, "Theradrim Shardling", "", 2, 0, nil, nil, 12310 },
        { 2, "Strike", "Theradrim Shardlings strike players, inflicting Physical damage.", 3, 0, nil, "ability_rogue_ambush", nil },
    },
    sections = {
        { 2, "Knock Away", "Landslide inflicts Physical damage to his current target, knocking them back.", 0, 0, 18670, "inv_gauntlets_05", nil },
        { 2, "Trample", "Landslide tramples all players within 10 yards, inflicting Physical damage.", 0, 0, 5568, "spell_nature_natureswrath", nil },
        { 2, "Landslide", "Landslide stuns all players within 100 yards for 8 sec and summons a Theradrim Shardling every 2 seconds.", 0, 0, nil, nil, nil },
        { 1, "Theradrim Shardling", "", 1, 0, nil, nil, 12310 },
        { 2, "Strike", "Theradrim Shardlings strike players, inflicting Physical damage.", 2, 0, nil, "ability_rogue_ambush", nil },
    },
}
J.Maraudon["Rotgrip"] = {
    overview = "Rotgrip bleeds her target with |cFF2959D3|Hspell:15976|h[Puncture]|h|r and heals herself with |cFF2959D3|Hspell:16495|h[Fatal Bite]|h|r.",
    roles = {
        tank = { "Hold Rotgrip and use cooldowns as needed." },
        healer = { "Heal through |cFF2959D3|Hspell:15976|h[Puncture]|h|r on the tank." },
        dps = { "Attack from behind Rotgrip." },
    },
    overviewTree = {
        { 1, "Rotgrip", "Hold Rotgrip and use cooldowns as needed. Heal through |cFF2959D3|Hspell:15976|h[Puncture]|h|r on the tank. Attack from behind Rotgrip.", 0, 0, nil, nil, nil },
        { 2, "Puncture", "Rotgrip punctures his current target, inflicting Physical damage every 2 seconds for 10 sec.", 1, 0, 15976, "ability_gouge", nil },
        { 2, "Fatal Bite", "Rotgrip bites his current target, inflicting Physical damage and healing himself for twice the amount of damage dealt.", 1, 0, 16495, "ability_backstab", nil },
    },
    sections = {
        { 2, "Puncture", "Rotgrip punctures his current target, inflicting Physical damage every 2 seconds for 10 sec.", 0, 0, 15976, "ability_gouge", nil },
        { 2, "Fatal Bite", "Rotgrip bites his current target, inflicting Physical damage and healing himself for twice the amount of damage dealt.", 0, 0, 16495, "ability_backstab", nil },
    },
}
J.Maraudon["Princess Theradras"] = {
    overview = "Princess Theradras |cFF2959D3|Hspell:3391|h[Thrash]|h|res, fears the group with |cFF2959D3|Hspell:21869|h[Repulsive Gaze]|h|r, throws |cFF2959D3|Hspell:21832|h[Boulder]|h|rs and shakes the ground with |cFF2959D3|Hspell:21909|h[Dust Field]|h|r.",
    roles = {
        tank = { "Taunt Theradras back after |cFF2959D3|Hspell:21869|h[Repulsive Gaze]|h|r." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:21909|h[Dust Field]|h|r and |cFF2959D3|Hspell:21832|h[Boulder]|h|r." },
        dps = { "Stay spread out so |cFF2959D3|Hspell:21832|h[Boulder]|h|r hits only one player." },
    },
    overviewTree = {
        { 1, "Princess Theradras", "Taunt Theradras back after |cFF2959D3|Hspell:21869|h[Repulsive Gaze]|h|r. Heal everyone hit by |cFF2959D3|Hspell:21909|h[Dust Field]|h|r and |cFF2959D3|Hspell:21832|h[Boulder]|h|r. Stay spread out so |cFF2959D3|Hspell:21832|h[Boulder]|h|r hits only one player.", 0, 0, nil, nil, nil },
        { 2, "Thrash", "Princess Theradras thrashes, attacking 2 additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Repulsive Gaze", "Princess Theradras gazes at her current target, fearing all players within 8 yards for 8 sec.", 1, 0, 21869, "ability_golemthunderclap", nil },
        { 2, "Boulder", "Princess Theradras hurls a boulder at a random player, inflicting Physical damage, interrupting casting and stunning them for 2 sec.", 1, 0, 21832, "ability_throw", nil },
        { 2, "Dust Field", "Princess Theradras shakes the ground, inflicting Nature damage to all players within 20 yards, knocking them back.", 1, 0, 21909, "spell_nature_cyclone", nil },
    },
    sections = {
        { 2, "Thrash", "Princess Theradras thrashes, attacking 2 additional times.", 0, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Repulsive Gaze", "Princess Theradras gazes at her current target, fearing all players within 8 yards for 8 sec.", 0, 0, 21869, "ability_golemthunderclap", nil },
        { 2, "Boulder", "Princess Theradras hurls a boulder at a random player, inflicting Physical damage, interrupting casting and stunning them for 2 sec.", 0, 0, 21832, "ability_throw", nil },
        { 2, "Dust Field", "Princess Theradras shakes the ground, inflicting Nature damage to all players within 20 yards, knocking them back.", 0, 0, 21909, "spell_nature_cyclone", nil },
    },
}

J.ZulFarrak = J.ZulFarrak or {}
J.ZulFarrak["Hydromancer Velratha"] = {
    overview = "Hydromancer Velratha casts |cFF2959D3Water Bolt|r, heals with |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r and summons |cFF2959D3Crashing Wave|r.",
    roles = {
        tank = { "Hold Velratha's attention." },
        healer = { "Heal the target of |cFF2959D3Water Bolt|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r first, then |cFF2959D3Water Bolt|r." },
    },
    overviewTree = {
        { 1, "Hydromancer Velratha", "Hold Velratha's attention. Heal the target of |cFF2959D3Water Bolt|r. Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r first, then |cFF2959D3Water Bolt|r.", 0, 0, nil, nil, nil },
        { 2, "Healing Wave", "Hydromancer Velratha heals an ally for 4385.2.", 1, 64, 12491, "spell_nature_magicimmunity", nil },
        { 2, "Water Bolt", "Hydromancer Velratha hurls a watery bolt at a player, inflicting 50 Frost damage.", 1, 64, nil, nil, nil },
        { 2, "Crashing Wave", "Hydromancer Velratha summons a typhoon that inflicts 25 Frost damage to all players in front of her and knocks them back.", 1, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Healing Wave", "Hydromancer Velratha heals an ally for 4385.2.", 0, 64, 12491, "spell_nature_magicimmunity", nil },
        { 2, "Water Bolt", "Hydromancer Velratha hurls a watery bolt at a player, inflicting 50 Frost damage.", 0, 64, nil, nil, nil },
        { 2, "Crashing Wave", "Hydromancer Velratha summons a typhoon that inflicts 25 Frost damage to all players in front of her and knocks them back.", 0, 0, nil, nil, nil },
    },
}
J.ZulFarrak["Gahz'rilla"] = {
    overview = "Gahz'rilla is a giant hydra who shoots |cFF2959D3|Hspell:11131|h[Icicle]|h|rs, freezes players with |cFF2959D3|Hspell:11836|h[Freeze Solid]|h|r and slams the ground with |cFF2959D3|Hspell:11902|h[Gahz'rilla Slam]|h|r.",
    roles = {
        tank = { "Hold Gahz'rilla's attention; |cFF2959D3|Hspell:11902|h[Gahz'rilla Slam]|h|r throws everyone into the air." },
        healer = { "Dispel |cFF2959D3|Hspell:11836|h[Freeze Solid]|h|r and heal through |cFF2959D3|Hspell:11902|h[Gahz'rilla Slam]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:11131|h[Icicle]|h|r and |cFF2959D3|Hspell:11836|h[Freeze Solid]|h|r." },
    },
    overviewTree = {
        { 1, "Gahz'rilla", "Hold Gahz'rilla's attention; |cFF2959D3|Hspell:11902|h[Gahz'rilla Slam]|h|r throws everyone into the air. Dispel |cFF2959D3|Hspell:11836|h[Freeze Solid]|h|r and heal through |cFF2959D3|Hspell:11902|h[Gahz'rilla Slam]|h|r. Interrupt |cFF2959D3|Hspell:11131|h[Icicle]|h|r and |cFF2959D3|Hspell:11836|h[Freeze Solid]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Icicle", "Gahz'rilla shoots a bolt of ice, inflicting 375 Frost damage to a random player and slowing their movement speed by 50% for 10 sec.", 1, 68, 11131, "spell_frost_frostbolt02", nil },
        { 2, "Freeze Solid", "Gahz'rilla freezes a player, stunning them and inflicting 100 Frost damage every 3 seconds for 10 sec.", 1, 196, 11836, "spell_frost_glacier", nil },
        { 2, "Gahz'rilla Slam", "Gahz'rilla slams the ground, inflicting 50 Physical damage to all players within 20 yards and knocking them into the air.", 1, 48, 11902, "ability_devour", nil },
    },
    sections = {
        { 2, "Icicle", "Gahz'rilla shoots a bolt of ice, inflicting 375 Frost damage to a random player and slowing their movement speed by 50% for 10 sec.", 0, 68, 11131, "spell_frost_frostbolt02", nil },
        { 2, "Freeze Solid", "Gahz'rilla freezes a player, stunning them and inflicting 100 Frost damage every 3 seconds for 10 sec.", 0, 196, 11836, "spell_frost_glacier", nil },
        { 2, "Gahz'rilla Slam", "Gahz'rilla slams the ground, inflicting 50 Physical damage to all players within 20 yards and knocking them into the air.", 0, 48, 11902, "ability_devour", nil },
    },
}
J.ZulFarrak["Zerillis (Rare)"] = {
    overview = "Zerillis traps players with |cFF2959D3|Hspell:6533|h[Net]|h|r and slows them with |cFF2959D3|Hspell:12551|h[Frost Shot]|h|r.",
    roles = {
        tank = { "Hold Zerillis in place." },
        healer = { "Dispel |cFF2959D3|Hspell:12551|h[Frost Shot]|h|r." },
        dps = { "Burn Zerillis quickly." },
    },
    overviewTree = {
        { 1, "Zerillis (Rare)", "Hold Zerillis in place. Dispel |cFF2959D3|Hspell:12551|h[Frost Shot]|h|r. Burn Zerillis quickly.", 0, 0, nil, nil, nil },
        { 2, "Net", "Zerillis immobilizes a player for 10 sec.", 1, 0, 6533, "ability_ensnare", nil },
        { 2, "Frost Shot", "Zerillis shoots at a player, inflicting 0 additional Frost damage and slowing its movement by 60% for 10 sec.", 1, 0, 12551, "spell_ice_magicdamage", nil },
    },
}
J.ZulFarrak["Antu'sul"] = {
    overview = "Antu'sul heals himself and his servants, drops |cFF2959D3|Hspell:11899|h[Healing Ward]|h|r and |cFF2959D3|Hspell:8376|h[Earthgrab Totem]|h|r, and calls Servants of Antu'sul as his health drops.",
    roles = {
        tank = { "Pick up the Servants of Antu'sul as they appear." },
        healer = { "Heal through |cFF2959D3|Hspell:2860|h[Chain Lightning]|h|r and dispel |cFF2959D3Petrify|r." },
        dps = { "Destroy |cFF2959D3|Hspell:11899|h[Healing Ward]|h|r quickly.", "Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r." },
    },
    overviewTree = {
        { 1, "Antu'sul", "Pick up the Servants of Antu'sul as they appear. Heal through |cFF2959D3|Hspell:2860|h[Chain Lightning]|h|r and dispel |cFF2959D3Petrify|r. Destroy |cFF2959D3|Hspell:11899|h[Healing Ward]|h|r quickly. Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Healing Wave", "Antu'sul heals an ally for 4385.2.", 1, 64, nil, "spell_nature_magicimmunity", nil },
        { 2, "Healing Ward", "Antu'sul summons a Greater Healing Ward at his feet for 30 sec. The Greater Healing Ward heals all of Antu'sul's allies within 10 yards for 150 every 3 sec until destroyed.", 1, 34, nil, "spell_holy_layonhands", nil },
        { 2, "Earthgrab Totem", "Antu'sul summons an Earthgrab Totem at his feet for 30 sec. The Earthgrab Totem immobilizies all players within 10 yards for 4 sec every 5 sec until destroyed.", 1, 2, 8376, "spell_nature_naturetouchdecay", nil },
        { 2, "Earth Shock", "Antu'sul shocks a player, inflicting 1005.7 Nature damage and interrupting spellcasting for 2 sec.", 1, 0, 10413, "spell_nature_earthshock", nil },
        { 2, "Chain Lightning", "Antu'sul strikes an enemy with a lightning bolt that arcs to other nearby players, inflicting 1169.4 Nature damage and jumping to up to 3 nearby enemies.", 1, 4, 2860, "spell_nature_chainlightning", nil },
        { 2, "Healing Wave of Antu'sul", "At 25% remaining health, Antu'sul heals himself for 2400.", 1, 96, 11895, "spell_holy_heal02", nil },
        { 1, "Servants of Antu'sul", "At 75% and 25% remaining health, Antu'sul summons a Servant of Antu'sul to assist him in battle.", 1, 1, nil, nil, 601 },
        { 2, "Petrify", "Servant of Antu'sul stuns a player for 8 sec but increases their armor by 30%.", 2, 128, nil, nil, nil },
    },
    sections = {
        { 2, "Healing Wave", "Antu'sul heals an ally for 4385.2.", 0, 64, nil, "spell_nature_magicimmunity", nil },
        { 2, "Healing Ward", "Antu'sul summons a Greater Healing Ward at his feet for 30 sec. The Greater Healing Ward heals all of Antu'sul's allies within 10 yards for 150 every 3 sec until destroyed.", 0, 34, nil, "spell_holy_layonhands", nil },
        { 2, "Earthgrab Totem", "Antu'sul summons an Earthgrab Totem at his feet for 30 sec. The Earthgrab Totem immobilizies all players within 10 yards for 4 sec every 5 sec until destroyed.", 0, 2, 8376, "spell_nature_naturetouchdecay", nil },
        { 2, "Earth Shock", "Antu'sul shocks a player, inflicting 1005.7 Nature damage and interrupting spellcasting for 2 sec.", 0, 0, 10413, "spell_nature_earthshock", nil },
        { 2, "Chain Lightning", "Antu'sul strikes an enemy with a lightning bolt that arcs to other nearby players, inflicting 1169.4 Nature damage and jumping to up to 3 nearby enemies.", 0, 4, 2860, "spell_nature_chainlightning", nil },
        { 2, "Healing Wave of Antu'sul", "At 25% remaining health, Antu'sul heals himself for 2400.", 0, 96, 11895, "spell_holy_heal02", nil },
        { 1, "Servants of Antu'sul", "At 75% and 25% remaining health, Antu'sul summons a Servant of Antu'sul to assist him in battle.", 0, 1, nil, nil, 601 },
        { 2, "Petrify", "Servant of Antu'sul stuns a player for 8 sec but increases their armor by 30%.", 1, 128, nil, nil, nil },
    },
}
J.ZulFarrak["Theka the Martyr"] = {
    overview = "Theka the Martyr spreads |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r, takes a shadow form with |cFF2959D3Shadow Transformation|r and casts |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r.",
    roles = {
        tank = { "Expect Theka to hit harder after |cFF2959D3Shadow Transformation|r." },
        healer = { "Cure |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r and dispel |cFF2959D3|Hspell:14032|h[Shadow Word: Pain]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Theka the Martyr", "Expect Theka to hit harder after |cFF2959D3Shadow Transformation|r. Cure |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r and dispel |cFF2959D3|Hspell:14032|h[Shadow Word: Pain]|h|r. Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Fevered Plague", "Theka the Martyr plagues a player, inflicting 250 Nature damage and an additional 11 Nature damage every 5 sec for 3 min.", 1, 1088, 8600, "spell_nature_nullifydisease", nil },
        { 2, "Shadow Transformation", "At 30% remaining health Theka the Martyr transforms, increasing his resistance to Physical and Shadow damage by 1% for 30 sec.", 1, 0, nil, nil, nil },
        { 2, "Shadow Bolt Volley", "Theka hurls missiles of dark magic, inflicting 877 Shadow damage to nearby enemies.", 1, 64, nil, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Word: Pain", "Theka utters a word of darkness, inflicting 280.7 Shadow damage to an enemy every 3 sec for 18 sec.", 1, 128, nil, "spell_shadow_shadowwordpain", nil },
        { 2, "Curse of the Martyr", "Theka curses a random target, transforming them into a scarab for 4 sec and sounding the toll of persecution which draws the attention of nearby scarabs.", 1, 35, nil, nil, nil },
    },
    sections = {
        { 2, "Fevered Plague", "Theka the Martyr plagues a player, inflicting 250 Nature damage and an additional 11 Nature damage every 5 sec for 3 min.", 0, 1088, 8600, "spell_nature_nullifydisease", nil },
        { 2, "Shadow Transformation", "At 30% remaining health Theka the Martyr transforms, increasing his resistance to Physical and Shadow damage by 1% for 30 sec.", 0, 0, nil, nil, nil },
        { 2, "Shadow Bolt Volley", "Theka hurls missiles of dark magic, inflicting 877 Shadow damage to nearby enemies.", 0, 64, nil, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Word: Pain", "Theka utters a word of darkness, inflicting 280.7 Shadow damage to an enemy every 3 sec for 18 sec.", 0, 128, nil, "spell_shadow_shadowwordpain", nil },
        { 2, "Curse of the Martyr", "Theka curses a random target, transforming them into a scarab for 4 sec and sounding the toll of persecution which draws the attention of nearby scarabs.", 0, 35, nil, nil, nil },
    },
}
J.ZulFarrak["Witch Doctor Zum'rah"] = {
    overview = "Witch Doctor Zum'rah raises Zul'Farrak Zombies from the graves and summons a |cFF2959D3|Hspell:11086|h[Ward of Zum'rah]|h|r.",
    roles = {
        tank = { "Pick up the Zul'Farrak Zombies as they rise." },
        healer = { "Heal through |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r." },
        dps = { "Destroy |cFF2959D3|Hspell:11086|h[Ward of Zum'rah]|h|r quickly.", "Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r and |cFF2959D3|Hspell:12739|h[Shadow Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Witch Doctor Zum'rah", "Pick up the Zul'Farrak Zombies as they rise. Heal through |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r. Destroy |cFF2959D3|Hspell:11086|h[Ward of Zum'rah]|h|r quickly. Interrupt |cFF2959D3|Hspell:12491|h[Healing Wave]|h|r and |cFF2959D3|Hspell:12739|h[Shadow Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Awaken Zul'Farrak Zombie", "Witch Doctor Zum'rah raises a Zul'Farrak Zombie from a nearby grave.", 1, 1, nil, nil, nil },
        { 1, "Zul'Farrak Zombie", "Zul'Farrak Zombies are risen from the grave to fight for Witch Doctor Zum'rah.", 2, 0, nil, nil, 6417 },
        { 2, "Ward of Zum'rah", "Witch Doctor Zum'rah summons a Ward of Zum'rah at his feet for 20 sec. The Ward of Zum'rah summons a Skeleton of Zum'rah every 5 seconds.", 1, 35, 11086, "spell_totem_wardofdraining", nil },
        { 1, "Skeleton of Zum'rah", "Skeletons of Zum'rah fight for Witch Doctor Zum'rah.", 2, 0, nil, nil, 200 },
        { 2, "Healing Wave", "Witch Doctor Zum'rah heals an ally for 4385.2.", 1, 64, 12491, "spell_nature_magicimmunity", nil },
        { 2, "Shadow Bolt", "Witch Doctor Zum'rah hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 1, 64, 12739, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bolt Volley", "Witch Doctor Zum'rah hurls missiles of dark magic, inflicting 877 Shadow damage to all players within 30 yards.", 1, 64, 15245, "spell_shadow_shadowbolt", nil },
    },
    sections = {
        { 2, "Awaken Zul'Farrak Zombie", "Witch Doctor Zum'rah raises a Zul'Farrak Zombie from a nearby grave.", 0, 1, nil, nil, nil },
        { 1, "Zul'Farrak Zombie", "Zul'Farrak Zombies are risen from the grave to fight for Witch Doctor Zum'rah.", 1, 0, nil, nil, 6417 },
        { 2, "Ward of Zum'rah", "Witch Doctor Zum'rah summons a Ward of Zum'rah at his feet for 20 sec. The Ward of Zum'rah summons a Skeleton of Zum'rah every 5 seconds.", 0, 35, 11086, "spell_totem_wardofdraining", nil },
        { 1, "Skeleton of Zum'rah", "Skeletons of Zum'rah fight for Witch Doctor Zum'rah.", 1, 0, nil, nil, 200 },
        { 2, "Healing Wave", "Witch Doctor Zum'rah heals an ally for 4385.2.", 0, 64, 12491, "spell_nature_magicimmunity", nil },
        { 2, "Shadow Bolt", "Witch Doctor Zum'rah hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 0, 64, 12739, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bolt Volley", "Witch Doctor Zum'rah hurls missiles of dark magic, inflicting 877 Shadow damage to all players within 30 yards.", 0, 64, 15245, "spell_shadow_shadowbolt", nil },
    },
}
J.ZulFarrak["Nekrum Gutchewer"] = {
    overview = "Nekrum Gutchewer fights alongside Shadowpriest Sezz'ziz, spreading |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r and |cFF2959D3|Hspell:15496|h[Cleave]|h|ring.",
    roles = {
        tank = { "Face Nekrum away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r." },
        healer = { "Cure |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r." },
        dps = { "Kill Sezz'ziz first so he cannot heal Nekrum." },
    },
    overviewTree = {
        { 1, "Nekrum Gutchewer", "Face Nekrum away from the group so only you take |cFF2959D3|Hspell:15496|h[Cleave]|h|r. Cure |cFF2959D3|Hspell:8600|h[Fevered Plague]|h|r. Kill Sezz'ziz first so he cannot heal Nekrum.", 0, 0, nil, nil, nil },
        { 2, "Fevered Plague", "Nekrum Gutchewer plagues a player, inflicting 250 Nature damage and additional 11 Nature damage every 5 sec for 3 min.", 1, 1088, 8600, "spell_nature_nullifydisease", nil },
        { 2, "Cleave", "Nekrum Gutchewer inflicts Physical damage on up to 3 enemies in front of him.", 1, 0, nil, "ability_warrior_cleave", nil },
    },
    sections = {
        { 2, "Fevered Plague", "Nekrum Gutchewer plagues a player, inflicting 250 Nature damage and additional 11 Nature damage every 5 sec for 3 min.", 0, 1088, 8600, "spell_nature_nullifydisease", nil },
        { 2, "Cleave", "Nekrum Gutchewer inflicts Physical damage on up to 3 enemies in front of him.", 0, 0, nil, "ability_warrior_cleave", nil },
    },
}
J.ZulFarrak["Shadowpriest Sezz'ziz"] = {
    overview = "Shadowpriest Sezz'ziz heals his allies and casts |cFF2959D3|Hspell:15537|h[Shadow Bolt]|h|r and |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r.",
    roles = {
        tank = { "Pick up Sezz'ziz and keep him near Nekrum." },
        healer = { "Dispel |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r and heal through |cFF2959D3|Hspell:15537|h[Shadow Bolt]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and |cFF2959D3|Hspell:8362|h[Renew]|h|r, and dispel |cFF2959D3|Hspell:8362|h[Renew]|h|r from Sezz'ziz." },
    },
    overviewTree = {
        { 1, "Shadowpriest Sezz'ziz", "Pick up Sezz'ziz and keep him near Nekrum. Dispel |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r and heal through |cFF2959D3|Hspell:15537|h[Shadow Bolt]|h|r. Interrupt |cFF2959D3|Hspell:12039|h[Heal]|h|r and |cFF2959D3|Hspell:8362|h[Renew]|h|r, and dispel |cFF2959D3|Hspell:8362|h[Renew]|h|r from Sezz'ziz.", 0, 0, nil, nil, nil },
        { 2, "Shadow Bolt", "Shadow Priest Sezz'ziz hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 1, 64, 15537, "spell_shadow_shadowbolt", nil },
        { 2, "Psychic Scream", "Shadow Priest Sezz'ziz lets out a psychic scream, causing all players within 8 yards to flee for 6 sec.", 1, 128, 13704, "spell_shadow_psychicscream", nil },
        { 2, "Renew", "Shadow Priest Sezz'ziz renews an ally, healing them for 5% of their health every 3 sec for 20 sec.", 1, 192, 8362, "spell_holy_renew", nil },
        { 2, "Heal", "Shadow Priest Sezz'ziz heals an ally for 3724.5.", 1, 64, 12039, "spell_holy_heal", nil },
    },
    sections = {
        { 2, "Shadow Bolt", "Shadow Priest Sezz'ziz hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 0, 64, 15537, "spell_shadow_shadowbolt", nil },
        { 2, "Psychic Scream", "Shadow Priest Sezz'ziz lets out a psychic scream, causing all players within 8 yards to flee for 6 sec.", 0, 128, 13704, "spell_shadow_psychicscream", nil },
        { 2, "Renew", "Shadow Priest Sezz'ziz renews an ally, healing them for 5% of their health every 3 sec for 20 sec.", 0, 192, 8362, "spell_holy_renew", nil },
        { 2, "Heal", "Shadow Priest Sezz'ziz heals an ally for 3724.5.", 0, 64, 12039, "spell_holy_heal", nil },
    },
}
J.ZulFarrak["Sergeant Bly"] = {
    overview = "Sergeant Bly interrupts spells with |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r and strikes back with |cFF2959D3|Hspell:12170|h[Revenge]|h|r.",
    roles = {
        tank = { "Hold Bly's attention." },
        healer = { "Avoid being in Bly's melee range; |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r will interrupt your heals." },
        dps = { "Attack from behind Bly." },
    },
    overviewTree = {
        { 1, "Sergeant Bly", "Hold Bly's attention. Avoid being in Bly's melee range; |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r will interrupt your heals. Attack from behind Bly.", 0, 0, nil, nil, nil },
        { 2, "Shield Bash", "Sergeant Bly bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec.", 1, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Revenge", "Sergeant Bly instantly counterattack a player for 16 to 20 damage. Revenge must follow a block, dodge, or parry.", 1, 0, 12170, "ability_warrior_revenge", nil },
    },
}
J.ZulFarrak["Chief Ukorz Sandscalp"] = {
    overview = "Chief Ukorz Sandscalp fights alongside Ruuzlu. Both |cFF2959D3|Hspell:15716|h[Enrage]|h|r at low health.",
    roles = {
        tank = { "Pick up Ukorz and Ruuzlu and face them away from the group." },
        healer = { "Expect heavy damage on the tank when they |cFF2959D3|Hspell:15716|h[Enrage]|h|r; Ruuzlu can |cFF2959D3Execute|r players at low health." },
        dps = { "Kill Ruuzlu first, then Ukorz." },
    },
    overviewTree = {
        { 1, "Chief Ukorz Sandscalp", "Ukorz cleaves everything in front of him and enrages as his health drops. Face him away from the group and kill him after Ruuzlu.", 0, 0, nil, nil, 6439 },
        { 2, "Wide Slash", "Chief Ukorz Sandscalp inflicts Physical damage to all players in front of him.", 1, 0, 11837, "ability_warrior_cleave", nil },
        { 2, "Cleave", "Chief Ukorz Sandscalp inflicts Physical damage on up to 3 enemies in front of him.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Frenzy", "Chief Ukorz Sandscalp frenzies, increasing his attack speed by 50% for 2 min.", 1, 2048, nil, nil, nil },
        { 2, "Enrage", "When Ruuzlu dies, Chief Ukorz enrages, increasing his damage done by 30% and his attack speed by 40%.", 1, 2080, nil, "spell_shadow_unholyfrenzy", nil },
        { 1, "Ruuzlu", "Ruuzlu fights beside his chief and can Execute players at low health. Kill Ruuzlu first.", 0, 1, nil, nil, 6687 },
        { 2, "Execute", "Ruuzlu attempts to finish off a wounded enemy by inflicting heavy Physical damage to a target with less than 20% health.", 1, 36, nil, nil, nil },
        { 2, "Cleave", "Ruuzlu inflicts Physical damage on up to 2 enemies in front of him.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Enrage", "When Chief Ukorz dies, Ruuzlu enrages, increasing his damage done by 30% and his attack speed by 40%.", 1, 2080, nil, "spell_shadow_unholyfrenzy", nil },
    },
    sections = {
        { 1, "Chief Ukorz Sandscalp", "", 0, 0, nil, nil, 6439 },
        { 2, "Wide Slash", "Chief Ukorz Sandscalp inflicts Physical damage to all players in front of him.", 1, 0, 11837, "ability_warrior_cleave", nil },
        { 2, "Cleave", "Chief Ukorz Sandscalp inflicts Physical damage on up to 3 enemies in front of him.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Frenzy", "Chief Ukorz Sandscalp frenzies, increasing his attack speed by 50% for 2 min.", 1, 2048, nil, nil, nil },
        { 2, "Enrage", "When Ruuzlu dies, Chief Ukorz enrages, increasing his damage done by 30% and his attack speed by 40%.", 1, 2080, nil, "spell_shadow_unholyfrenzy", nil },
        { 1, "Ruuzlu", "", 0, 1, nil, nil, 6687 },
        { 2, "Execute", "Ruuzlu attempts to finish off a wounded enemy by inflicting heavy Physical damage to a target with less than 20% health.", 1, 36, nil, nil, nil },
        { 2, "Cleave", "Ruuzlu inflicts Physical damage on up to 2 enemies in front of him.", 1, 0, 15496, "ability_warrior_cleave", nil },
        { 2, "Enrage", "When Chief Ukorz dies, Ruuzlu enrages, increasing his damage done by 30% and his attack speed by 40%.", 1, 2080, nil, "spell_shadow_unholyfrenzy", nil },
    },
}

J.KroldokStronghold = J.KroldokStronghold or {}
J.KroldokStronghold["Slavecrusher Grox"] = {
    overview = "Slavecrusher Grox is the first boss of Krol'dok Stronghold. The trash on the way to him, including a long patrol, is harder than Grox himself.",
    roles = {
        tank = { "Let the patrol pass before you pull, and keep Grox facing away from the group." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r and players hit by |cFF2959D3|Hspell:11428|h[Knockdown]|h|r." },
        dps = { "Clear the trash around Grox before engaging so nothing joins the fight." },
    },
    overviewTree = {
        { 1, "Slavecrusher Grox", "Let the patrol pass before you pull, and keep Grox facing away from the group. Heal the tank through |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r and players hit by |cFF2959D3|Hspell:11428|h[Knockdown]|h|r. Clear the trash around Grox before engaging so nothing joins the fight.", 0, 0, nil, nil, nil },
        { 2, "Force Compliance", "", 1, 0, 1280085, nil, nil },
        { 2, "Knockdown", "", 1, 0, 11428, nil, nil },
        { 2, "Bloodlust", "", 1, 0, 21049, nil, nil },
    },
}
J.KroldokStronghold["Twilight Commander Zarmok"] = {
    overview = "Twilight Commander Zarmok leads the cultists of Krol'dok. He spins through nearby players with |cFF2959D3|Hspell:1280011|h[Rending Whirl]|h|r, leaving a heavy bleed. His death opens the great gate behind him.",
    roles = {
        tank = { "Use cooldowns when Zarmok |cFF2959D3|Hspell:8599|h[Enrage]|h|rs." },
        healer = { "Keep the tank topped up through the bleed from |cFF2959D3|Hspell:1280011|h[Rending Whirl]|h|r, and remove bleeds if your class can." },
        dps = { "Melee should step away from Zarmok during |cFF2959D3|Hspell:1280011|h[Rending Whirl]|h|r." },
    },
    overviewTree = {
        { 1, "Twilight Commander Zarmok", "Use cooldowns when Zarmok |cFF2959D3|Hspell:8599|h[Enrage]|h|rs. Keep the tank topped up through the bleed from |cFF2959D3|Hspell:1280011|h[Rending Whirl]|h|r, and remove bleeds if your class can. Melee should step away from Zarmok during |cFF2959D3|Hspell:1280011|h[Rending Whirl]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Rending Whirl", "", 1, 0, 1280011, nil, nil },
        { 2, "Strike", "", 1, 0, 12057, nil, nil },
        { 2, "Enrage", "", 1, 0, 8599, nil, nil },
    },
}
J.KroldokStronghold["War Handler Ashka"] = {
    overview = "War Handler Ashka keeps the stronghold's war wolves and orders them onto a target with |cFF2959D3|Hspell:1282076|h[Command: Kill!]|h|r. She may stand away from the main path.",
    roles = {
        tank = { "Pick up Ashka's wolves along with Ashka." },
        healer = { "Heal the target of |cFF2959D3|Hspell:1282076|h[Command: Kill!]|h|r quickly." },
        dps = { "Kill the wolves first, then Ashka." },
    },
    overviewTree = {
        { 1, "War Handler Ashka", "Pick up Ashka's wolves along with Ashka. Heal the target of |cFF2959D3|Hspell:1282076|h[Command: Kill!]|h|r quickly. Kill the wolves first, then Ashka.", 0, 0, nil, nil, nil },
        { 2, "Command: Kill!", "", 1, 0, 1282076, nil, nil },
        { 2, "Battle Shout", "", 1, 0, 9128, nil, nil },
        { 2, "Strike", "", 1, 0, 12057, nil, nil },
    },
}
J.KroldokStronghold["Nar'gurk"] = {
    overview = "Nar'gurk the Corruptor takes control of a player with |cFF2959D3|Hspell:1280259|h[Convert]|h|r and turns them against the group.",
    roles = {
        tank = { "Fight near cover so you can break line of sight, and hold Nar'gurk's attention while a player is converted." },
        healer = { "Heal through |cFF2959D3|Hspell:1280356|h[Shadow Bolt Volley]|h|r and |cFF2959D3|Hspell:1293696|h[Demonic Brand]|h|r, and move out of |cFF2959D3|Hspell:1280353|h[Consecration]|h|r." },
        dps = { "Use crowd control on converted players rather than killing them.", "Interrupt |cFF2959D3|Hspell:1280356|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Nar'gurk", "Fight near cover so you can break line of sight, and hold Nar'gurk's attention while a player is converted. Heal through |cFF2959D3|Hspell:1280356|h[Shadow Bolt Volley]|h|r and |cFF2959D3|Hspell:1293696|h[Demonic Brand]|h|r, and move out of |cFF2959D3|Hspell:1280353|h[Consecration]|h|r. Use crowd control on converted players rather than killing them. Interrupt |cFF2959D3|Hspell:1280356|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Convert", "", 1, 0, 1280259, nil, nil },
        { 2, "Demonic Brand", "", 1, 0, 1293696, nil, nil },
        { 2, "Shadow Bolt Volley", "", 1, 0, 1280356, nil, nil },
        { 2, "Consecration", "", 1, 0, 1280353, nil, nil },
    },
}
J.KroldokStronghold["Bossman Toof"] = {
    overview = "Bossman Toof waits with his shamans after the long wooden bridge, on the climb to the last boss.",
    roles = {
        tank = { "Use cooldowns for |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r and pick up Toof's shamans." },
        healer = { "Expect reduced healing on the tank from |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r." },
        dps = { "Kill the shamans first, then Toof." },
    },
    overviewTree = {
        { 1, "Bossman Toof", "Use cooldowns for |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r and pick up Toof's shamans. Expect reduced healing on the tank from |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r. Kill the shamans first, then Toof.", 0, 0, nil, nil, nil },
        { 2, "Mortal Strike", "", 1, 0, 16856, nil, nil },
        { 2, "Thunderclap", "", 1, 0, 15548, nil, nil },
        { 2, "Demoralizing Shout", "", 1, 0, 16244, nil, nil },
    },
}
J.KroldokStronghold["Overlord Mugg"] = {
    overview = "Overlord Mugg fights with a weapon in each hand, swapping between |cFF2959D3|Hspell:1282393|h[Set of Maces]|h|r and |cFF2959D3|Hspell:1282394|h[Set of Mauls]|h|r, and leaps across his hall. Two Krol'dok Centurions fight beside him.",
    roles = {
        tank = { "Pick up the Centurions as well as Mugg.", "Their attacks reduce the healing you receive." },
        healer = { "Spread out so Mugg's leaps hit as few players as possible." },
        dps = { "Kill the Centurions first, then Mugg.", "Stay spread out." },
    },
    overviewTree = {
        { 1, "Overlord Mugg", "Pick up the Centurions as well as Mugg. Their attacks reduce the healing you receive. Spread out so Mugg's leaps hit as few players as possible. Kill the Centurions first, then Mugg. Stay spread out.", 0, 0, nil, nil, nil },
        { 2, "Mugg's Fury", "", 1, 0, 1282387, nil, nil },
        { 2, "Crushing Slam", "", 1, 0, 1282397, nil, nil },
        { 2, "Set of Maces", "", 1, 0, 1282393, nil, nil },
        { 2, "Set of Mauls", "", 1, 0, 1282394, nil, nil },
    },
}

J.SunkenTemple = J.SunkenTemple or {}
J.SunkenTemple["Atal'alarion"] = {
    overview = "Atal'alarion is the guardian of the Temple. He stuns with |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r and knocks players back with |cFF2959D3|Hspell:12887|h[Sweeping Slam]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:12887|h[Sweeping Slam]|h|r does not throw you far." },
        healer = { "Heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns." },
        dps = { "Stay behind Atal'alarion to avoid |cFF2959D3|Hspell:12887|h[Sweeping Slam]|h|r." },
    },
    overviewTree = {
        { 1, "Atal'alarion", "Fight with your back to a wall so |cFF2959D3|Hspell:12887|h[Sweeping Slam]|h|r does not throw you far. Heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns. Stay behind Atal'alarion to avoid |cFF2959D3|Hspell:12887|h[Sweeping Slam]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Ground Tremor", "Atal'alarion stuns nearby players, rendering them unable to move or attack for 2 sec.", 1, 0, 6524, "spell_nature_earthquake", nil },
        { 2, "Sweeping Slam", "Atal'alarion inflicts normal damage plus 50 to players in a cone in front of him, knocking them back.", 1, 0, 12887, "ability_devour", nil },
    },
}
J.SunkenTemple["Atal'ai Defenders"] = {
    overview = "Six troll defenders guard the Temple's balconies. Each must be defeated to reach Jammal'an.",
    roles = {
        tank = { "Pick up each defender and face it away from the group." },
        healer = { "Remove |cFF2959D3|Hspell:12279|h[Curse of Blood]|h|r and dispel |cFF2959D3|Hspell:118|h[Polymorph]|h|r." },
        dps = { "Interrupt Mijan's heals and destroy |cFF2959D3|Hspell:12506|h[Atal'ai Skeleton Totem]|h|r." },
    },
    overviewTree = {
        { 1, "Gasher", "Gasher turns players into sheep with Polymorph. Dispel it from the tank.", 0, 0, nil, nil, 6698 },
        { 2, "Polymorph", "Gasher transforms the player into a sheep, forcing them to wander around for up to 20 sec. While wandering, the sheep cannot attack or cast spells but will regenerate very quickly. Any damage will transform the target back into its normal form. Only one target can be polymorphed at a time. Only works on Beasts, Humanoids and Critters.", 1, 0, 118, "spell_nature_polymorph", nil },
        { 1, "Loro", "Loro strikes with Shield Spike. He is a simple melee fight.", 0, 0, nil, nil, 6700 },
        { 2, "Shield Spike", "", 1, 0, 12782, "inv_ammo_arrow_01", nil },
        { 1, "Hukku", "Hukku curses players with Curse of Blood. Remove the curse from the tank.", 0, 0, nil, nil, 6702 },
        { 2, "Curse of Blood", "Hukku increases the Physical damage taken by a player by 1 for 10 min.", 1, 0, 12279, "spell_shadow_ritualofsacrifice", nil },
        { 1, "Zolo", "Zolo casts Chain Lightning and drops an Atal'ai Skeleton Totem. Destroy the totem and spread out.", 0, 0, nil, nil, 6699 },
        { 2, "Chain Lightning", "Zolo hurls a lightning bolt at the player, dealing 417 to 466 Nature damage and then jumping to additional nearby players. Each jump reduces the damage by 30%. Affects 3 total targets.", 1, 0, 2860, "spell_nature_chainlightning", nil },
        { 2, "Atal'ai Skeleton Totem", "Zolo casts an Atal'ai Totem, which lasts 1 min. and periodically summons an Atal'ai Skeleton. Each Skeleton lasts 30 sec.", 1, 0, 12506, "spell_shadow_raisedead", nil },
        { 1, "Mijan", "Mijan is a healer. Interrupt his heals and destroy his Healing Ward.", 0, 0, nil, nil, 6707 },
        { 2, "Healing Ward", "Mijan summons a ward that lasts 30 sec. and periodically heals allies in an area around it.", 1, 0, 11899, "spell_holy_layonhands", nil },
        { 2, "Healing Wave", "Mijan calls upon Nature magic to heal an ally.", 1, 0, 12492, "spell_nature_magicimmunity", nil },
        { 2, "Renew", "Mijan heals an ally for 5 damage every 3 sec. for 20 sec.", 1, 0, 8362, "spell_holy_renew", nil },
        { 2, "Thorns Aura", "Mijan causes 20 Nature damage to any creature that strikes a nearby party member. Players may only have one aura on them per paladin at any one time. The aura lasts 1 min.", 1, 0, 8148, "spell_nature_thorns", nil },
        { 1, "Zul'Lor", "Zul'Lor cleaves and weakens players with Frailty. Face him away from the group.", 0, 0, nil, nil, 6701 },
        { 2, "Cleave", "Zul'Lor inflicts normal damage plus 10 to a player and their nearest ally.", 1, 0, 5532, "ability_warrior_cleave", nil },
        { 2, "Frailty", "Zul'Lor reduces all attributes of nearby players by 10 for 1 min.", 1, 0, 12530, "spell_shadow_animatedead", nil },
    },
}
J.SunkenTemple["Dreamscythe"] = {
    overview = "Dreamscythe is one of the Wardens of the Dream, guarding the Shade of Eranikus with |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r and |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r.",
    roles = {
        tank = { "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        dps = { "Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range." },
    },
    overviewTree = {
        { 1, "Dreamscythe", "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range.", 0, 0, nil, nil, nil },
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 1, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 2, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 2, 0, 12882, "spell_nature_earthbind", nil },
    },
    stages = {
        { "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0 },
    },
    sections = {
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 1, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 1, 0, 12882, "spell_nature_earthbind", nil },
    },
}
J.SunkenTemple["Weaver"] = {
    overview = "Weaver is one of the Wardens of the Dream, guarding the Shade of Eranikus with |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r and |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r.",
    roles = {
        tank = { "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        dps = { "Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range." },
    },
    overviewTree = {
        { 1, "Weaver", "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range.", 0, 0, nil, nil, nil },
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 1, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 2, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 2, 0, 12882, "spell_nature_earthbind", nil },
    },
    stages = {
        { "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0 },
    },
    sections = {
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 1, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 1, 0, 12882, "spell_nature_earthbind", nil },
    },
}
J.SunkenTemple["Avatar of Hakkar"] = {
    overview = "The Avatar of Hakkar mind controls players with |cFF2959D3|Hspell:12888|h[Cause Insanity]|h|r and curses them with |cFF2959D3|Hspell:12889|h[Curse of Tongues]|h|r.",
    roles = {
        tank = { "Keep the Avatar's attention; mind-controlled players will attack the group." },
        healer = { "Remove |cFF2959D3|Hspell:12889|h[Curse of Tongues]|h|r." },
        dps = { "Use crowd control on mind-controlled players rather than killing them." },
    },
    overviewTree = {
        { 1, "Avatar of Hakkar", "Keep the Avatar's attention; mind-controlled players will attack the group. Remove |cFF2959D3|Hspell:12889|h[Curse of Tongues]|h|r. Use crowd control on mind-controlled players rather than killing them.", 0, 0, nil, nil, nil },
        { 2, "Cause Insanity", "The Avatar of Hakkar drives a player insane, causing them to attack their own allies for 6 sec. Players driven insane will attack 50% faster and move 80% faster.", 1, 0, 12888, "spell_shadow_shadowworddominate", nil },
        { 2, "Curse of Tongues", "The Avatar of Hakkar curses a player, reducing their casting speed by 50% for 15 sec.", 1, 256, 12889, "spell_shadow_curseoftounges", nil },
        { 2, "Lash", "The Avatar of Hakkar lashes out at his current target, stunning them for 2 sec. In addition, Lash has a 10% chance of disarming its target for 5 sec.", 1, 0, 25852, "ability_criticalstrike", nil },
    },
    sections = {
        { 2, "Cause Insanity", "The Avatar of Hakkar drives a player insane, causing them to attack their own allies for 6 sec. Players driven insane will attack 50% faster and move 80% faster.", 0, 0, 12888, "spell_shadow_shadowworddominate", nil },
        { 2, "Curse of Tongues", "The Avatar of Hakkar curses a player, reducing their casting speed by 50% for 15 sec.", 0, 256, 12889, "spell_shadow_curseoftounges", nil },
        { 2, "Lash", "The Avatar of Hakkar lashes out at his current target, stunning them for 2 sec. In addition, Lash has a 10% chance of disarming its target for 5 sec.", 0, 0, 25852, "ability_criticalstrike", nil },
    },
}
J.SunkenTemple["Jammal'an the Prophet"] = {
    overview = "Jammal'an the Prophet fights alongside Ogom the Wretched, hexes players with |cFF2959D3|Hspell:12480|h[Hex of Jammal'an]|h|r and calls down |cFF2959D3|Hspell:12468|h[Flamestrike]|h|r.",
    roles = {
        tank = { "Pick up Jammal'an and Ogom." },
        healer = { "Remove |cFF2959D3|Hspell:12493|h[Curse of Weakness]|h|r and dispel |cFF2959D3|Hspell:11639|h[Shadow Word: Pain]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12492|h[Healing Wave]|h|r, move out of |cFF2959D3|Hspell:12468|h[Flamestrike]|h|r and destroy |cFF2959D3|Hspell:8376|h[Earthgrab Totem]|h|r." },
    },
    overviewTree = {
        { 1, "Jammal'an the Prophet", "Jammal'an hexes players, drops Earthgrab Totems and calls down Flamestrike. Interrupt his Healing Wave and move out of Flamestrike.", 0, 0, nil, nil, 6708 },
        { 2, "Healing Wave", "Jammal'an the Prophet heals an ally.", 1, 0, 12492, "spell_nature_magicimmunity", nil },
        { 2, "Flamestrike", "Jammal'an the Prophet calls down a pillar of flame, inflicting Fire damage to all players within 5 yards of the targeted area and additional Fire damage every 2 seconds for 8 sec.", 1, 0, 12468, "spell_fire_selfdestruct", nil },
        { 2, "Earthgrab Totem", "Jammal'an the Prophet summons an Earthgrab Totem at his feet for 30 sec. Earthgrab Totem immobilizes all players within 10 yards every 5 seconds.", 1, 0, 8376, "spell_nature_naturetouchdecay", nil },
        { 2, "Hex of Jammal'an", "Jammal'an the Prophet hexes a player, increasing their damage by 400%, transforming them and causing them to attack their allies.", 1, 0, 12480, "spell_shadow_antishadow", nil },
        { 1, "Ogom the Wretched", "Ogom the Wretched joins Jammal'an the Prophet in battle.\n\nOgom curses and shadow-bolts players while Jammal'an fights. Remove his curses and interrupt Shadow Bolt.", 0, 0, nil, nil, 6709 },
        { 2, "Curse of Weakness", "Ogom the Wretched curses a player, reducing their Physical damage done.", 1, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 2, "Shadow Word: Pain", "Ogom the Wretched utters a word of darkness, inflicting Shadow damage to a player every 3 seconds for 18 sec.", 1, 128, 11639, "spell_shadow_shadowwordpain", nil },
        { 2, "Shadow Bolt", "Ogom the Wretched hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1, 64, 12471, "spell_shadow_shadowbolt", nil },
    },
    sections = {
        { 2, "Healing Wave", "Jammal'an the Prophet heals an ally.", 0, 0, 12492, "spell_nature_magicimmunity", nil },
        { 2, "Flamestrike", "Jammal'an the Prophet calls down a pillar of flame, inflicting Fire damage to all players within 5 yards of the targeted area and additional Fire damage every 2 seconds for 8 sec.", 0, 0, 12468, "spell_fire_selfdestruct", nil },
        { 2, "Earthgrab Totem", "Jammal'an the Prophet summons an Earthgrab Totem at his feet for 30 sec. Earthgrab Totem immobilizes all players within 10 yards every 5 seconds.", 0, 0, 8376, "spell_nature_naturetouchdecay", nil },
        { 2, "Hex of Jammal'an", "Jammal'an the Prophet hexes a player, increasing their damage by 400%, transforming them and causing them to attack their allies.", 0, 0, 12480, "spell_shadow_antishadow", nil },
        { 1, "Ogom the Wretched", "Ogom the Wretched joins Jammal'an the Prophet in battle.", 0, 0, nil, nil, 6709 },
        { 2, "Curse of Weakness", "Ogom the Wretched curses a player, reducing their Physical damage done.", 1, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 2, "Shadow Word: Pain", "Ogom the Wretched utters a word of darkness, inflicting Shadow damage to a player every 3 seconds for 18 sec.", 1, 128, 11639, "spell_shadow_shadowwordpain", nil },
        { 2, "Shadow Bolt", "Ogom the Wretched hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1, 64, 12471, "spell_shadow_shadowbolt", nil },
    },
}
J.SunkenTemple["Morphaz"] = {
    overview = "Morphaz is one of the Wardens of the Dream, guarding the Shade of Eranikus with |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r and |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r.",
    roles = {
        tank = { "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        dps = { "Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range." },
    },
    overviewTree = {
        { 1, "Morphaz", "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range.", 0, 0, nil, nil, nil },
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 1, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 2, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 2, 0, 12882, "spell_nature_earthbind", nil },
    },
    stages = {
        { "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0 },
    },
    sections = {
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 1, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 1, 0, 12882, "spell_nature_earthbind", nil },
    },
}
J.SunkenTemple["Hazzas"] = {
    overview = "Hazzas is one of the Wardens of the Dream, guarding the Shade of Eranikus with |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r and |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r.",
    roles = {
        tank = { "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r." },
        dps = { "Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range." },
    },
    overviewTree = {
        { 1, "Hazzas", "Face the dragon away from the group to avoid |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Heal the tank through |cFF2959D3|Hspell:12533|h[Acid Breath]|h|r. Stay behind the dragon and out of |cFF2959D3|Hspell:12882|h[Wing Flap]|h|r range.", 0, 0, nil, nil, nil },
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 1, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 2, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 2, 0, 12882, "spell_nature_earthbind", nil },
    },
    stages = {
        { "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0 },
    },
    sections = {
        { 0, "The Wardens of the Dream", "Dreamscythe, Weaver, Morphaz and Hazzas defend the Shade of Eranikus with their lives.", 0, 0, nil, nil, nil },
        { 2, "Acid Breath", "The Wardens of the Dream breath acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of them.", 1, 0, 12533, "spell_nature_acid_01", nil },
        { 2, "Wing Flap", "The Wardens of the Dream thrash their wings, knocking all players in front of them backwards.", 1, 0, 12882, "spell_nature_earthbind", nil },
    },
}
J.SunkenTemple["Shade of Eranikus"] = {
    overview = "The Shade of Eranikus puts players into a |cFF2959D3|Hspell:12890|h[Deep Slumber]|h|r, |cFF2959D3|Hspell:3391|h[Thrash]|h|res and breathes acid.",
    roles = {
        tank = { "Face Eranikus away from the group and use cooldowns during |cFF2959D3|Hspell:3391|h[Thrash]|h|r." },
        healer = { "Dispel |cFF2959D3|Hspell:12890|h[Deep Slumber]|h|r from sleeping players." },
        dps = { "Stay behind Eranikus and out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range." },
    },
    overviewTree = {
        { 1, "Shade of Eranikus", "Face Eranikus away from the group and use cooldowns during |cFF2959D3|Hspell:3391|h[Thrash]|h|r. Dispel |cFF2959D3|Hspell:12890|h[Deep Slumber]|h|r from sleeping players. Stay behind Eranikus and out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Deep Slumber", "The Shade of Eranikus lulls a player into a deep sleep for 15 sec, stunning them and making them invulnerable.", 1, 128, 12890, "spell_shadow_cripple", nil },
        { 2, "Thrash", "The Shade of Eranikus thrashes his current target, attacking 2 additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "War Stomp", "The Shade of Eranikus stomps, stunning all players within 5 yards for 5 sec.", 1, 0, 11876, "ability_bullrush", nil },
        { 2, "Acid Breath", "The Shade of Eranikus breaths acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of him.", 1, 0, 12891, "spell_nature_acid_01", nil },
    },
    sections = {
        { 2, "Deep Slumber", "The Shade of Eranikus lulls a player into a deep sleep for 15 sec, stunning them and making them invulnerable.", 0, 128, 12890, "spell_shadow_cripple", nil },
        { 2, "Thrash", "The Shade of Eranikus thrashes his current target, attacking 2 additional times.", 0, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "War Stomp", "The Shade of Eranikus stomps, stunning all players within 5 yards for 5 sec.", 0, 0, 11876, "ability_bullrush", nil },
        { 2, "Acid Breath", "The Shade of Eranikus breaths acid, inflicting Nature damage instantly and additional Nature damage every 5 seconds for 45 sec to all players in front of him.", 0, 0, 12891, "spell_nature_acid_01", nil },
    },
}

J.BlackrockDepths = J.BlackrockDepths or {}
J.BlackrockDepths["High Interrogator Gerstahn"] = {
    overview = "High Interrogator Gerstahn burns mana with |cFF2959D3|Hspell:14033|h[Mana Burn]|h|r, fears the group with |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r and shields herself with |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r.",
    roles = {
        tank = { "Hold Gerstahn's attention and taunt her back after |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r." },
        healer = { "Dispel |cFF2959D3|Hspell:14032|h[Shadow Word: Pain]|h|r and |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:14033|h[Mana Burn]|h|r and dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r from Gerstahn." },
    },
    overviewTree = {
        { 1, "High Interrogator Gerstahn", "Hold Gerstahn's attention and taunt her back after |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r. Dispel |cFF2959D3|Hspell:14032|h[Shadow Word: Pain]|h|r and |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r. Interrupt |cFF2959D3|Hspell:14033|h[Mana Burn]|h|r and dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r from Gerstahn.", 0, 0, nil, nil, nil },
        { 2, "Mana Burn", "High Interrogator Gerstahn inflicts Shadow damage to a player and drains a portion of their mana.", 1, 64, 14033, "spell_shadow_manaburn", nil },
        { 2, "Psychic Scream", "High Interrogator Gerstahn causes all players within 8 yards to run in fear for 6 sec.", 1, 128, 13704, "spell_shadow_psychicscream", nil },
        { 2, "Shadow Word: Pain", "High Interrogator Gerstahn inflicts a player with Shadow Word: Pain.  Shadow Word: Pain inflicts Shadow damage every 3 seconds for 18 sec.", 1, 128, 14032, "spell_shadow_shadowwordpain", nil },
        { 2, "Shadow Shield", "High Interrogator Gerstahn surrounds herself in a dark shield, absorbing up to 200 damage for 30 sec.", 1, 128, 12040, "spell_shadow_antishadow", nil },
    },
    sections = {
        { 2, "Mana Burn", "High Interrogator Gerstahn inflicts Shadow damage to a player and drains a portion of their mana.", 0, 64, 14033, "spell_shadow_manaburn", nil },
        { 2, "Psychic Scream", "High Interrogator Gerstahn causes all players within 8 yards to run in fear for 6 sec.", 0, 128, 13704, "spell_shadow_psychicscream", nil },
        { 2, "Shadow Word: Pain", "High Interrogator Gerstahn inflicts a player with Shadow Word: Pain.  Shadow Word: Pain inflicts Shadow damage every 3 seconds for 18 sec.", 0, 128, 14032, "spell_shadow_shadowwordpain", nil },
        { 2, "Shadow Shield", "High Interrogator Gerstahn surrounds herself in a dark shield, absorbing up to 200 damage for 30 sec.", 0, 128, 12040, "spell_shadow_antishadow", nil },
    },
}
J.BlackrockDepths["Lord Roccor"] = {
    overview = "Lord Roccor stuns with |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r and casts |cFF2959D3|Hspell:13728|h[Earth Shock]|h|r and |cFF2959D3|Hspell:13729|h[Flame Shock]|h|r.",
    roles = {
        tank = { "Hold Roccor's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:13729|h[Flame Shock]|h|r and heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r range." },
    },
    overviewTree = {
        { 1, "Lord Roccor", "Hold Roccor's attention. Dispel |cFF2959D3|Hspell:13729|h[Flame Shock]|h|r and heal through |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r stuns. Ranged attackers stay out of |cFF2959D3|Hspell:6524|h[Ground Tremor]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Ground Tremor", "Lord Roccor stuns all players within 20 yards for 2 sec.", 1, 0, 6524, "spell_nature_earthquake", nil },
        { 2, "Earth Shock", "Lord Roccor inflicts Nature damage to a player and interrupts any spell they are casting.", 1, 0, 13728, "spell_nature_earthshock", nil },
        { 2, "Flame Shock", "Lord Roccor inflicts Fire damage to a player.  Flame Shock continues to burn that player for Fire damage every 3 seconds for 12 sec.", 1, 128, 13729, "spell_fire_flameshock", nil },
    },
    sections = {
        { 2, "Ground Tremor", "Lord Roccor stuns all players within 20 yards for 2 sec.", 0, 0, 6524, "spell_nature_earthquake", nil },
        { 2, "Earth Shock", "Lord Roccor inflicts Nature damage to a player and interrupts any spell they are casting.", 0, 0, 13728, "spell_nature_earthshock", nil },
        { 2, "Flame Shock", "Lord Roccor inflicts Fire damage to a player.  Flame Shock continues to burn that player for Fire damage every 3 seconds for 12 sec.", 0, 128, 13729, "spell_fire_flameshock", nil },
    },
}
J.BlackrockDepths["Houndmaster Grebmar"] = {
    overview = "Houndmaster Grebmar |cFF2959D3|Hspell:15615|h[Pummel]|h|rs, weakens the group with |cFF2959D3|Hspell:13730|h[Demoralizing Shout]|h|r and flees at 15% health.",
    roles = {
        tank = { "Hold Grebmar's attention; he hits harder during |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r." },
        healer = { "Avoid Grebmar's melee range so |cFF2959D3|Hspell:15615|h[Pummel]|h|r does not interrupt your heals." },
        dps = { "Dispel |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r and stop Grebmar from fleeing at 15% health." },
    },
    overviewTree = {
        { 1, "Houndmaster Grebmar", "Hold Grebmar's attention; he hits harder during |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r. Avoid Grebmar's melee range so |cFF2959D3|Hspell:15615|h[Pummel]|h|r does not interrupt your heals. Dispel |cFF2959D3|Hspell:21049|h[Bloodlust]|h|r and stop Grebmar from fleeing at 15% health.", 0, 0, nil, nil, nil },
        { 2, "Dual Wield", "Houndmaster Gremar wields a weapon in each hand.", 1, 0, nil, nil, nil },
        { 2, "Demoralizing Shout", "Houndmaster Grebmar reduces the attack power of all players within 10 yards for 30 sec.", 1, 0, 13730, "ability_warrior_warcry", nil },
        { 2, "Pummel", "Houndmaster Grembar inflicts Physical damage to a player and interrupts any spell casting for 5 sec.", 1, 0, 15615, "inv_gauntlets_04", nil },
        { 2, "Bloodlust", "Houndmaster Grebmar sends an ally into a frenzy, increasing their attack speed by 30% for 30 sec.", 1, 128, 21049, "spell_nature_bloodlust", nil },
        { 0, "Run Away! Run Away!", "Houndmaster Grebmar will flee at 15% health remaining.", 1, 0, nil, nil, nil },
    },
    stages = {
        { "Run Away! Run Away!", "Houndmaster Grebmar will flee at 15% health remaining.", 0 },
    },
    sections = {
        { 2, "Dual Wield", "Houndmaster Gremar wields a weapon in each hand.", 0, 0, nil, nil, nil },
        { 2, "Demoralizing Shout", "Houndmaster Grebmar reduces the attack power of all players within 10 yards for 30 sec.", 0, 0, 13730, "ability_warrior_warcry", nil },
        { 2, "Pummel", "Houndmaster Grembar inflicts Physical damage to a player and interrupts any spell casting for 5 sec.", 0, 0, 15615, "inv_gauntlets_04", nil },
        { 2, "Bloodlust", "Houndmaster Grebmar sends an ally into a frenzy, increasing their attack speed by 30% for 30 sec.", 0, 128, 21049, "spell_nature_bloodlust", nil },
        { 0, "Run Away! Run Away!", "Houndmaster Grebmar will flee at 15% health remaining.", 0, 0, nil, nil, nil },
    },
}
J.BlackrockDepths["Ring of Law"] = {
    overview = "High Justice Grimstone sentences the group to fight in the Ring of Law: first waves of beasts, then a single champion picked at random.",
    roles = {
        tank = { "Pick up each wave as it is released, then the final champion." },
        healer = { "Cure poisons and diseases from the beast waves, and remove curses from the champion's attacks." },
        dps = { "Kill each wave quickly.", "Learn the final champion's abilities, shown under Abilities." },
    },
    overviewTree = {
        { 1, "High Justice Grimstone", "High Justice Grimstone sentences players to death in the Ring of Law.  Players must face randomly selected monsters and defeat them to proceed.\n\nHigh Justice Grimstone sends out a single, final monster for players to fight.\n\nGrimstone watches from above and is not fought. Defeat his final champion, picked at random from the six below, to win the trial.", 0, 0, nil, nil, 9329 },
        { 1, "Grizzle", "Grizzle frenzies at 50% health and stuns nearby players. Use cooldowns when he frenzies.", 0, 0, nil, nil, 7873 },
        { 2, "Frenzy", "At 50% health remaining, Grizzle increases his melee attack speed by 50% for 2 min.", 1, 32, nil, nil, nil },
        { 2, "Cleave", "Grizzle inflicts Physical damage to a player and up to 2 adjacent players.", 1, 0, 15579, "ability_warrior_cleave", nil },
        { 2, "Ground Tremor", "Grizzle stuns all players within 20 yards for 2 sec.", 1, 0, 6524, "spell_nature_earthquake", nil },
        { 1, "Anub'shiah", "Anub'shiah is a warlock who curses, webs and banishes players. Remove curses and interrupt her spells.", 0, 0, nil, nil, 3004 },
        { 2, "Shadow Bolt", "Anub'shiah inflicts Shadow damage to a player.", 1, 0, 15472, "spell_shadow_shadowbolt", nil },
        { 2, "Curse of Tongues", "Anub'shiah forces all players within 30 yards to speak in Demonic, reducing their casting speed by 50% for 15 sec.", 1, 292, 15470, "spell_shadow_curseoftounges", nil },
        { 2, "Enveloping Web", "Anub'shiah traps a player in webs for 8 sec.  Enveloping Web prevents all spell casting, immobilizes the affected player, and slows their melee attack speed by 100%.", 1, 0, 15471, "spell_nature_earthbind", nil },
        { 2, "Demon Armor", "Anub'shiah is protect by demonic energies.  Demon Armor increases Anub'shiah's armor, Shadow resistance, and health regeneration.", 1, 128, 13787, "spell_shadow_ragingscream", nil },
        { 2, "Banish", "Anub'shiah banishes a player to the void.  While banished, players are immune to all attacks and spells; but they are unable to take any actions.", 1, 0, nil, "spell_shadow_cripple", nil },
        { 2, "Curse of Weakness", "Anub'shiah decreases the Physical damage a player inflicts for 2 min.", 1, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 1, "Eviscerator", "Eviscerator shields himself from magic. Physical attackers should do most of the damage while Anti-Magic Shield is up.", 0, 0, nil, nil, 523 },
        { 2, "Anti-Magic Shield", "Eviscerator surrounds himself with an Anti-Magic Shield that prevents all magic damage for 10 sec.", 1, 2, 7121, "spell_shadow_antimagicshell", nil },
        { 2, "Vicious Rend", "Eviscerator viciously rends a player, inflicting Physical damage every 3 seconds for 15 sec.", 1, 0, 16095, "ability_gouge", nil },
        { 2, "Shadow Bolt Volley", "Eviscerator inflicts Shadow damage to all players within 30 yards.", 1, 0, 28599, "spell_shadow_shadowbolt", nil },
        { 1, "Ok'thor the Breaker", "Ok'thor is a mage who polymorphs and slows players. Dispel Polymorph and interrupt his bolts.", 0, 0, nil, nil, 11538 },
        { 2, "Arcane Bolt", "Ok'thor the Breaker inflicts Arcane damage to a player.", 1, 0, 25055, "spell_arcane_starfire", nil },
        { 2, "Arcane Explosion", "Ok'thor the Breaker inflicts Arcane damage to all players within 30 yards.", 1, 0, 26192, "spell_nature_wispsplode", nil },
        { 2, "Slow", "Ok'thor the Breaker slows the melee and ranged attack speed, spell casting speed, and movement speed of all players within 20 yards for 10 sec.  Attack speed and casting speed are slowed by 54%.  Movement speed is slowed by 60%.", 1, 128, 13747, "spell_nature_slow", nil },
        { 2, "Polymorph", "Ok'thor the Breaker transforms a player into a sheep for 20 sec.", 1, 128, 14621, "spell_nature_polymorph", nil },
        { 1, "Hedrum the Creeper", "Hedrum poisons and webs players, and Crazed wipes her current target's threat. Cure poisons and be ready to taunt.", 0, 0, nil, nil, 8271 },
        { 2, "Baneful Poison", "Hedrum the Creeper inflicts Nature damage to a player.  Baneful Poison continues to inflict Nature damage to the affected player every 5 seconds for 2 min.  Baneful Poison stacks up to 3 charges.", 1, 512, 15475, "spell_nature_corrosivebreath", nil },
        { 2, "Web Explosion", "Hedrum the Creeper immobilizes all players within 30 yards for 10 sec.", 1, 0, 15474, "ability_ensnare", nil },
        { 2, "Crazed", "Hedrum the Creeper will periodically set the threat of her current target to zero.", 1, 1, nil, nil, nil },
        { 2, "Paralyzing Poison", "Hedrum the Creeper stuns a player for 8 sec.", 1, 512, 3609, "ability_poisonsting", nil },
        { 1, "Gorosh the Dervish", "Gorosh spins through the group with Whirlwind and uses Mortal Strike on the tank. Melee should move out of Whirlwind.", 0, 0, nil, nil, 8760 },
        { 2, "Dual Wield", "Gorosh the Dervish wields a weapon in each hand.", 1, 0, nil, nil, nil },
        { 2, "Whirlwind", "Gorosh the Dervish inflicts Physical damage to all players within 8 yards.", 1, 0, 15589, "ability_whirlwind", nil },
        { 2, "Bloodlust", "Gorosh the Dervish increases his melee attack speed by 30% for 30 sec.", 1, 128, 21049, "spell_nature_bloodlust", nil },
        { 2, "Mortal Strike", "Gorosh the Dervish inflicts Physical damage to a player.  Mortal Strike decreases the healing affected players receive by 50% for 5 sec.", 1, 4, 15708, "ability_warrior_savageblow", nil },
    },
    stages = {
        { "You Shall be Judged!", "High Justice Grimstone sentences players to death in the Ring of Law.  Players must face randomly selected monsters and defeat them to proceed.", 0 },
        { "Opening Statements", "High Justice Grimstone first selects a random monster for players to fight in the Ring of Law.  Two waves of the same monster type will attack players.  Possible monsters appear in the sections that follow.", 1 },
        { "Final Verdict!", "High Justice Grimstone sends out a single, final monster for players to fight.", 1 },
    },
    sections = {
        { 0, "You Shall be Judged!", "High Justice Grimstone sentences players to death in the Ring of Law.  Players must face randomly selected monsters and defeat them to proceed.", 0, 0, nil, nil, nil },
        { 0, "Opening Statements", "High Justice Grimstone first selects a random monster for players to fight in the Ring of Law.  Two waves of the same monster type will attack players.  Possible monsters appear in the sections that follow.", 1, 0, nil, nil, nil },
        { 1, "Burrowing Thundersnout", "", 2, 0, nil, nil, 8184 },
        { 2, "Lizard Bolt", "The Burrowing Thundersnout inflicts Nature damage to a player.", 3, 64, nil, nil, nil },
        { 2, "Thunderclap", "The Burrowing Thundersnout inflicts Nature damage to all players within 10 yards.  Thunderclap reduces the melee attack speed of players by 33% and their movement speed by 55% for 10 sec.", 3, 0, nil, "spell_nature_thunderclap", nil },
        { 2, "Disjunction", "The Burrowing Thundersnout affects players within 30 yards with Disjunction. Disjunction increases the Fire, Frost, and Arcane damage taken by the player by 50% for 5 min.", 3, 128, nil, nil, nil },
        { 1, "Borer Beetle", "", 2, 0, nil, nil, 7470 },
        { 2, "Pierce Armor", "Borer Beetle reduces a player's armor by 50% for 20 sec.", 3, 17, nil, "spell_shadow_vampiricaura", nil },
        { 2, "Putrid Enzyme", "Borer Beetle increases the Nature and Shadow damage taken by players within 30 yards by 50% for 5 min.", 3, 1028, nil, nil, nil },
        { 1, "Deep Stinger", "", 2, 0, nil, nil, 7347 },
        { 2, "Cleave", "The Deep Stinger inflicts Physical damage to a player and up to 2 adjacent targets.", 3, 0, 15579, "ability_warrior_cleave", nil },
        { 2, "Slowing Poison", "The Deep Stinger inflicts Slowing Poison to players it damages in melee combat.  Slowing Poison slows a player's melee attack speed by 25% and movement speed by 30% for 25 sec.", 3, 512, nil, nil, nil },
        { 2, "Barbed Sting", "The Deep Stinger slows the melee attack speed of all players within 30 yards by 54% for 5 min.", 3, 512, nil, nil, nil },
        { 1, "Dark Screecher", "", 2, 0, nil, nil, 1955 },
        { 2, "Sonic Burst", "The Dark Screecher inflicts Physical damage to all players within 10 yards and prevents them from spellcasting for 10 sec.", 3, 160, nil, "spell_shadow_teleport", nil },
        { 2, "Aural Shock", "The Dark Screecher slows the casting speed of all players within 30 yards by 35% for 5 min.", 3, 288, nil, nil, nil },
        { 1, "Dredge Worm", "", 2, 0, nil, nil, 8182 },
        { 2, "Venom Spit", "The Dredge Worm inflicts Nature damage to a player.  Venom Spit continues to inflict Nature damage to the affected player every 5 seconds for 10 sec.", 3, 576, nil, nil, nil },
        { 2, "Poison", "The Dredge Worm inflicts Nature damage to a player every 3 seconds for 30 sec.", 3, 512, nil, "spell_nature_corrosivebreath", nil },
        { 2, "Dredge Sickness", "The Dredge Worm reduces all attributes of all players within 30 yards by 25% for 5 min.", 3, 1056, nil, nil, nil },
        { 1, "Cave Creeper", "", 2, 0, nil, nil, 8014 },
        { 2, "Poison", "The Cave Creeper inflicts Poison to any player it damages with a melee attack.  Poison inflicts Nature damage to affected players every 3 seconds for 30 sec.", 3, 512, nil, "spell_nature_corrosivebreath", nil },
        { 2, "Web", "The Cave Creeper immobilizes a player for 10 sec.", 3, 0, nil, nil, nil },
        { 2, "Creeper Venom", "The Cave Creeper inflicts Creeper Venom to all players within 30 yards for 5 min.  Creeper Venom increases Physical damage inflicted to affected players by 30%.", 3, 528, nil, nil, nil },
        { 0, "Final Verdict!", "High Justice Grimstone sends out a single, final monster for players to fight.", 1, 0, nil, nil, nil },
        { 1, "Grizzle", "", 2, 0, nil, nil, 7873 },
        { 2, "Frenzy", "At 50% health remaining, Grizzle increases his melee attack speed by 50% for 2 min.", 3, 32, nil, nil, nil },
        { 2, "Cleave", "Grizzle inflicts Physical damage to a player and up to 2 adjacent players.", 3, 0, 15579, "ability_warrior_cleave", nil },
        { 2, "Ground Tremor", "Grizzle stuns all players within 20 yards for 2 sec.", 3, 0, 6524, "spell_nature_earthquake", nil },
        { 1, "Anub'shiah", "", 2, 0, nil, nil, 3004 },
        { 2, "Shadow Bolt", "Anub'shiah inflicts Shadow damage to a player.", 3, 0, 15472, "spell_shadow_shadowbolt", nil },
        { 2, "Curse of Tongues", "Anub'shiah forces all players within 30 yards to speak in Demonic, reducing their casting speed by 50% for 15 sec.", 3, 292, 15470, "spell_shadow_curseoftounges", nil },
        { 2, "Enveloping Web", "Anub'shiah traps a player in webs for 8 sec.  Enveloping Web prevents all spell casting, immobilizes the affected player, and slows their melee attack speed by 100%.", 3, 0, 15471, "spell_nature_earthbind", nil },
        { 2, "Demon Armor", "Anub'shiah is protect by demonic energies.  Demon Armor increases Anub'shiah's armor, Shadow resistance, and health regeneration.", 3, 128, 13787, "spell_shadow_ragingscream", nil },
        { 2, "Banish", "Anub'shiah banishes a player to the void.  While banished, players are immune to all attacks and spells; but they are unable to take any actions.", 3, 0, nil, "spell_shadow_cripple", nil },
        { 2, "Curse of Weakness", "Anub'shiah decreases the Physical damage a player inflicts for 2 min.", 3, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 1, "Eviscerator", "", 2, 0, nil, nil, 523 },
        { 2, "Anti-Magic Shield", "Eviscerator surrounds himself with an Anti-Magic Shield that prevents all magic damage for 10 sec.", 3, 2, 7121, "spell_shadow_antimagicshell", nil },
        { 2, "Vicious Rend", "Eviscerator viciously rends a player, inflicting Physical damage every 3 seconds for 15 sec.", 3, 0, 16095, "ability_gouge", nil },
        { 2, "Shadow Bolt Volley", "Eviscerator inflicts Shadow damage to all players within 30 yards.", 3, 0, 28599, "spell_shadow_shadowbolt", nil },
        { 1, "Ok'thor the Breaker", "", 2, 0, nil, nil, 11538 },
        { 2, "Arcane Bolt", "Ok'thor the Breaker inflicts Arcane damage to a player.", 3, 0, 25055, "spell_arcane_starfire", nil },
        { 2, "Arcane Explosion", "Ok'thor the Breaker inflicts Arcane damage to all players within 30 yards.", 3, 0, 26192, "spell_nature_wispsplode", nil },
        { 2, "Slow", "Ok'thor the Breaker slows the melee and ranged attack speed, spell casting speed, and movement speed of all players within 20 yards for 10 sec.  Attack speed and casting speed are slowed by 54%.  Movement speed is slowed by 60%.", 3, 128, 13747, "spell_nature_slow", nil },
        { 2, "Polymorph", "Ok'thor the Breaker transforms a player into a sheep for 20 sec.", 3, 128, 14621, "spell_nature_polymorph", nil },
        { 1, "Hedrum the Creeper", "", 2, 0, nil, nil, 8271 },
        { 2, "Baneful Poison", "Hedrum the Creeper inflicts Nature damage to a player.  Baneful Poison continues to inflict Nature damage to the affected player every 5 seconds for 2 min.  Baneful Poison stacks up to 3 charges.", 3, 512, 15475, "spell_nature_corrosivebreath", nil },
        { 2, "Web Explosion", "Hedrum the Creeper immobilizes all players within 30 yards for 10 sec.", 3, 0, 15474, "ability_ensnare", nil },
        { 2, "Crazed", "Hedrum the Creeper will periodically set the threat of her current target to zero.", 3, 1, nil, nil, nil },
        { 2, "Paralyzing Poison", "Hedrum the Creeper stuns a player for 8 sec.", 3, 512, 3609, "ability_poisonsting", nil },
        { 1, "Gorosh the Dervish", "", 2, 0, nil, nil, 8760 },
        { 2, "Dual Wield", "Gorosh the Dervish wields a weapon in each hand.", 3, 0, nil, nil, nil },
        { 2, "Whirlwind", "Gorosh the Dervish inflicts Physical damage to all players within 8 yards.", 3, 0, 15589, "ability_whirlwind", nil },
        { 2, "Bloodlust", "Gorosh the Dervish increases his melee attack speed by 30% for 30 sec.", 3, 128, 21049, "spell_nature_bloodlust", nil },
        { 2, "Mortal Strike", "Gorosh the Dervish inflicts Physical damage to a player.  Mortal Strike decreases the healing affected players receive by 50% for 5 sec.", 3, 4, 15708, "ability_warrior_savageblow", nil },
    },
}
J.BlackrockDepths["Pyromancer Loregrain"] = {
    overview = "Pyromancer Loregrain drops a Scorching Totem, casts |cFF2959D3|Hspell:15095|h[Molten Blast]|h|r and |cFF2959D3|Hspell:15616|h[Flame Shock]|h|r, and shields himself with |cFF2959D3|Hspell:15041|h[Fire Ward]|h|r.",
    roles = {
        tank = { "Hold Loregrain's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:15616|h[Flame Shock]|h|r and heal the target of |cFF2959D3|Hspell:15095|h[Molten Blast]|h|r." },
        dps = { "Destroy the Scorching Totem quickly.", "Interrupt |cFF2959D3|Hspell:15095|h[Molten Blast]|h|r." },
    },
    overviewTree = {
        { 1, "Pyromancer Loregrain", "Hold Loregrain's attention. Dispel |cFF2959D3|Hspell:15616|h[Flame Shock]|h|r and heal the target of |cFF2959D3|Hspell:15095|h[Molten Blast]|h|r. Destroy the Scorching Totem quickly. Interrupt |cFF2959D3|Hspell:15095|h[Molten Blast]|h|r.", 0, 0, nil, nil, nil },
        { 1, "Scorching Totem", "Pyromancer Loregrain summons a Scorching Totem at his feet that lasts for 35 sec and attacks players.", 1, 0, nil, nil, 4589 },
        { 2, "Scorch", "The Scorching Totem inflicts Fire damage to a player.", 2, 0, nil, nil, nil },
        { 2, "Flame Shock", "Pyromancer Loregrain inflicts Fire damage to a player. Flame Shock continues to inflict Fire damage to that player every 3 seconds for 12 sec.", 1, 128, 15616, "spell_fire_flameshock", nil },
        { 2, "Molten Blast", "Pyromancer Loregrain inflicts Fire damage to a player.", 1, 64, 15095, "spell_fire_fire", nil },
        { 2, "Fire Ward", "Pyromancer Loregrain protects himself against Fire damage for 1 min or until Fire Ward absorbs too much Fire damage.", 1, 128, 15041, "spell_fire_firearmor", nil },
    },
    sections = {
        { 1, "Scorching Totem", "Pyromancer Loregrain summons a Scorching Totem at his feet that lasts for 35 sec and attacks players.", 0, 0, nil, nil, 4589 },
        { 2, "Scorch", "The Scorching Totem inflicts Fire damage to a player.", 1, 0, nil, nil, nil },
        { 2, "Flame Shock", "Pyromancer Loregrain inflicts Fire damage to a player. Flame Shock continues to inflict Fire damage to that player every 3 seconds for 12 sec.", 0, 128, 15616, "spell_fire_flameshock", nil },
        { 2, "Molten Blast", "Pyromancer Loregrain inflicts Fire damage to a player.", 0, 64, 15095, "spell_fire_fire", nil },
        { 2, "Fire Ward", "Pyromancer Loregrain protects himself against Fire damage for 1 min or until Fire Ward absorbs too much Fire damage.", 0, 128, 15041, "spell_fire_firearmor", nil },
    },
}
J.BlackrockDepths["Lord Incendius"] = {
    overview = "Lord Incendius rains fire with |cFF2959D3|Hspell:13899|h[Fire Storm]|h|r, blasts nearby players with |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r and curses the group with |cFF2959D3|Hspell:26977|h[Curse of the Elemental Lord]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:14099|h[Mighty Blow]|h|r throws you back; fight with your back to the anvil." },
        healer = { "Remove |cFF2959D3|Hspell:26977|h[Curse of the Elemental Lord]|h|r and heal through |cFF2959D3|Hspell:13899|h[Fire Storm]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:13899|h[Fire Storm]|h|r.", "Ranged attackers stay out of |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r range." },
    },
    overviewTree = {
        { 1, "Lord Incendius", "|cFF2959D3|Hspell:14099|h[Mighty Blow]|h|r throws you back; fight with your back to the anvil. Remove |cFF2959D3|Hspell:26977|h[Curse of the Elemental Lord]|h|r and heal through |cFF2959D3|Hspell:13899|h[Fire Storm]|h|r. Move out of |cFF2959D3|Hspell:13899|h[Fire Storm]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Fire Storm", "Lord Incendius inflicts Fire damage to all players in a selected area 10 yards in diameter.  The Fire Storm will inflict Fire damage to any players in the area every 3 seconds for 30 sec.", 1, 0, 13899, "spell_fire_selfdestruct", nil },
        { 2, "Fiery Burst", "Lord Incendius inflicts fire damage to all players in a selected area 20 yards in diameter.", 1, 0, 13900, "spell_fire_firebolt", nil },
        { 2, "Mighty Blow", "Lord Incendius inflicts Physical damage to a player and knocks them back.", 1, 1, 14099, "inv_gauntlets_05", nil },
        { 2, "Curse of the Elemental Lord", "Lord Incendius reduces the Fire resistance of all players within 45 yards by 100 for 1 min.  This effect stacks up to 3 charges.", 1, 288, 26977, "spell_fire_lavaspawn", nil },
    },
    sections = {
        { 2, "Fire Storm", "Lord Incendius inflicts Fire damage to all players in a selected area 10 yards in diameter.  The Fire Storm will inflict Fire damage to any players in the area every 3 seconds for 30 sec.", 0, 0, 13899, "spell_fire_selfdestruct", nil },
        { 2, "Fiery Burst", "Lord Incendius inflicts fire damage to all players in a selected area 20 yards in diameter.", 0, 0, 13900, "spell_fire_firebolt", nil },
        { 2, "Mighty Blow", "Lord Incendius inflicts Physical damage to a player and knocks them back.", 0, 1, 14099, "inv_gauntlets_05", nil },
        { 2, "Curse of the Elemental Lord", "Lord Incendius reduces the Fire resistance of all players within 45 yards by 100 for 1 min.  This effect stacks up to 3 charges.", 0, 288, 26977, "spell_fire_lavaspawn", nil },
    },
}
J.BlackrockDepths["Warder Stilgiss"] = {
    overview = "Warder Stilgiss fights alongside his hound Verek, roots players with |cFF2959D3|Hspell:12674|h[Frost Nova]|h|r and casts |cFF2959D3|Hspell:12675|h[Frostbolt]|h|r.",
    roles = {
        tank = { "Pick up Verek when he joins, and use a cooldown when he |cFF2959D3|Hspell:15716|h[Enrage]|h|rs." },
        healer = { "Dispel |cFF2959D3|Hspell:12674|h[Frost Nova]|h|r and |cFF2959D3|Hspell:6136|h[Chilled]|h|r, and remove |cFF2959D3|Hspell:15042|h[Curse of Blood]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:12675|h[Frostbolt]|h|r.", "Kill Stilgiss first, then Verek." },
    },
    overviewTree = {
        { 1, "Warder Stilgiss", "Stilgiss is a frost mage who roots players with Frost Nova and casts Frostbolt. Interrupt Frostbolt and dispel his frost effects.", 0, 0, nil, nil, 9089 },
        { 2, "Frost Nova", "Warder Stilgiss inflicts Frost damage to players within 10 yards.  Players damaged by Frost Nova are immobilized for 8 sec.", 1, 128, 12674, "spell_frost_frostnova", nil },
        { 2, "Frostbolt", "Warder Stilgiss inflicts Frost damage to a player.  Frostbolt slows the movment speed of the player by 50% for 4 sec.", 1, 192, 12675, "spell_frost_frostbolt02", nil },
        { 2, "Frost Armor", "Warder Stilgiss armors himself in Frost, increasing his armor and causing melee attacks against him to inflict Chilled.", 1, 128, 12544, "spell_frost_frostarmor02", nil },
        { 2, "Chilled", "Frost Armor chills players who attack Warder Stilgiss with melee attacks.  Chilled players move 30% slower and attack 25% slower.  Chilled lasts for 5 sec.", 2, 128, nil, "spell_frost_frostarmor02", nil },
        { 2, "Frost Ward", "Warder Stilgiss shields himself against Frost damage for 1 min or until Frost Ward absorbs too much Frost damage.", 1, 128, 15044, "spell_frost_frostward", nil },
        { 1, "Verek", "Verek is Stilgiss's hound. He curses players and enrages. Kill Stilgiss first, then Verek.", 0, 0, nil, nil, 9019 },
        { 2, "Curse of Blood", "Verek curses a player, increasing the Physical damage they take from all sources for 10 min.", 1, 256, 15042, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Thrash", "Verek thrashes, attacking two additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "When Verek reaches 25% remaining health he enrages, increasing his physical damage done and attack speed for 2 min.", 1, 2048, nil, "spell_shadow_unholyfrenzy", nil },
    },
    sections = {
        { 2, "Frost Nova", "Warder Stilgiss inflicts Frost damage to players within 10 yards.  Players damaged by Frost Nova are immobilized for 8 sec.", 0, 128, 12674, "spell_frost_frostnova", nil },
        { 2, "Frostbolt", "Warder Stilgiss inflicts Frost damage to a player.  Frostbolt slows the movment speed of the player by 50% for 4 sec.", 0, 192, 12675, "spell_frost_frostbolt02", nil },
        { 2, "Frost Armor", "Warder Stilgiss armors himself in Frost, increasing his armor and causing melee attacks against him to inflict Chilled.", 0, 128, 12544, "spell_frost_frostarmor02", nil },
        { 2, "Chilled", "Frost Armor chills players who attack Warder Stilgiss with melee attacks.  Chilled players move 30% slower and attack 25% slower.  Chilled lasts for 5 sec.", 1, 128, nil, "spell_frost_frostarmor02", nil },
        { 2, "Frost Ward", "Warder Stilgiss shields himself against Frost damage for 1 min or until Frost Ward absorbs too much Frost damage.", 0, 128, 15044, "spell_frost_frostward", nil },
        { 1, "Verek", "", 0, 0, nil, nil, 9019 },
        { 2, "Curse of Blood", "Verek curses a player, increasing the Physical damage they take from all sources for 10 min.", 1, 256, 15042, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Thrash", "Verek thrashes, attacking two additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "When Verek reaches 25% remaining health he enrages, increasing his physical damage done and attack speed for 2 min.", 1, 2048, nil, "spell_shadow_unholyfrenzy", nil },
    },
}
J.BlackrockDepths["Panzor the Invincible (Rare)"] = {
    overview = "Panzor the Invincible reflects spells with |cFF2959D3|Hspell:9941|h[Spell Reflection]|h|r.",
    roles = {
        tank = { "Hold Panzor's attention." },
        healer = { "Focus healing on the tank." },
        dps = { "Casters should stop casting while |cFF2959D3|Hspell:9941|h[Spell Reflection]|h|r is up." },
    },
    overviewTree = {
        { 1, "Panzor the Invincible (Rare)", "Hold Panzor's attention. Focus healing on the tank. Casters should stop casting while |cFF2959D3|Hspell:9941|h[Spell Reflection]|h|r is up.", 0, 0, nil, nil, nil },
        { 2, "Spell Reflection", "", 1, 0, 9941, "spell_shadow_teleport", nil },
    },
}
J.BlackrockDepths["Fineous Darkvire"] = {
    overview = "Fineous Darkvire is a paladin who heals himself with |cFF2959D3|Hspell:15493|h[Holy Light]|h|r and strikes with |cFF2959D3|Hspell:13953|h[Holy Strike]|h|r.",
    roles = {
        tank = { "Hold Fineous's attention; |cFF2959D3|Hspell:11978|h[Kick]|h|r will interrupt your spells." },
        healer = { "Heal through |cFF2959D3|Hspell:13953|h[Holy Strike]|h|r on the tank." },
        dps = { "Interrupt |cFF2959D3|Hspell:15493|h[Holy Light]|h|r and dispel |cFF2959D3|Hspell:15346|h[Seal of Reckoning]|h|r." },
    },
    overviewTree = {
        { 1, "Fineous Darkvire", "Hold Fineous's attention; |cFF2959D3|Hspell:11978|h[Kick]|h|r will interrupt your spells. Heal through |cFF2959D3|Hspell:13953|h[Holy Strike]|h|r on the tank. Interrupt |cFF2959D3|Hspell:15493|h[Holy Light]|h|r and dispel |cFF2959D3|Hspell:15346|h[Seal of Reckoning]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Holy Strike", "Fineous Darkvire inflicts Holy damage to a player.", 1, 0, 13953, "ability_thunderbolt", nil },
        { 2, "Devotion Aura", "Devotion Aura increases the armor of Fineous Darkvire and any allies within 30 yards by 1080.", 1, 0, 8258, "spell_holy_devotionaura", nil },
        { 2, "Holy Light", "Fineous Darkvire heals himself or one of his allies.", 1, 64, 15493, "spell_holy_holybolt", nil },
        { 2, "Kick", "Fineous Darkvire inflicts Physical damage to a player and interrupts any spell being cast.", 1, 0, 11978, "ability_kick", nil },
        { 2, "Seal of Reckoning", "Fineous Darkvire blesses himself or an ally to heal themselves every time they damage a player in melee combat.  Seal of Reckoning lasts for 30 sec.", 1, 128, 15346, "spell_holy_sealofwrath", nil },
    },
    sections = {
        { 2, "Holy Strike", "Fineous Darkvire inflicts Holy damage to a player.", 0, 0, 13953, "ability_thunderbolt", nil },
        { 2, "Devotion Aura", "Devotion Aura increases the armor of Fineous Darkvire and any allies within 30 yards by 1080.", 0, 0, 8258, "spell_holy_devotionaura", nil },
        { 2, "Holy Light", "Fineous Darkvire heals himself or one of his allies.", 0, 64, 15493, "spell_holy_holybolt", nil },
        { 2, "Kick", "Fineous Darkvire inflicts Physical damage to a player and interrupts any spell being cast.", 0, 0, 11978, "ability_kick", nil },
        { 2, "Seal of Reckoning", "Fineous Darkvire blesses himself or an ally to heal themselves every time they damage a player in melee combat.  Seal of Reckoning lasts for 30 sec.", 0, 128, 15346, "spell_holy_sealofwrath", nil },
    },
}
J.BlackrockDepths["Bael'Gar"] = {
    overview = "Bael'Gar is a fire giant who splashes the group with |cFF2959D3|Hspell:23379|h[Magma Splash]|h|r and summons Spawns of Bael'Gar.",
    roles = {
        tank = { "Pick up the Spawns of Bael'Gar as they appear." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:23379|h[Magma Splash]|h|r." },
        dps = { "Kill the Spawns of Bael'Gar quickly, then return to Bael'Gar." },
    },
    overviewTree = {
        { 1, "Bael'Gar", "Pick up the Spawns of Bael'Gar as they appear. Heal everyone hit by |cFF2959D3|Hspell:23379|h[Magma Splash]|h|r. Kill the Spawns of Bael'Gar quickly, then return to Bael'Gar.", 0, 0, nil, nil, nil },
        { 2, "Magma Splash", "Players who strike Bael'Gar with melee attacks will suffer Fire Damage every 3 seconds for 30 sec.  Magma Splash stacks up to 3 times.", 1, 32, 23379, "spell_fire_immolation", nil },
        { 2, "Summon Spawn of Bael'Gar", "Bael'Gar inflicts Fire damage to all players in a random location and summons a Spawn of Bael'Gar that will aid him in battle.", 1, 16, 13895, "spell_fire_lavaspawn", nil },
        { 1, "Spawn of Bael'Gar", "Spawn of Bael'Gar defend Bael'Gar in battle.", 2, 1, nil, nil, 8573 },
    },
    sections = {
        { 2, "Magma Splash", "Players who strike Bael'Gar with melee attacks will suffer Fire Damage every 3 seconds for 30 sec.  Magma Splash stacks up to 3 times.", 0, 32, 23379, "spell_fire_immolation", nil },
        { 2, "Summon Spawn of Bael'Gar", "Bael'Gar inflicts Fire damage to all players in a random location and summons a Spawn of Bael'Gar that will aid him in battle.", 0, 16, 13895, "spell_fire_lavaspawn", nil },
        { 1, "Spawn of Bael'Gar", "Spawn of Bael'Gar defend Bael'Gar in battle.", 1, 1, nil, nil, 8573 },
    },
}
J.BlackrockDepths["General Angerforge"] = {
    overview = "General Angerforge calls for Anvilrage Reservists and Anvilrage Medics at 40% health.",
    roles = {
        tank = { "Pick up the Reservists when Angerforge calls for help, and keep Angerforge facing away from the group." },
        healer = { "Prepare for heavy damage on the tank once the reinforcements arrive." },
        dps = { "Kill the Anvilrage Medics first, before they run away at 15% health or heal their allies." },
    },
    overviewTree = {
        { 1, "General Angerforge", "Pick up the Reservists when Angerforge calls for help, and keep Angerforge facing away from the group. Prepare for heavy damage on the tank once the reinforcements arrive. Kill the Anvilrage Medics first, before they run away at 15% health or heal their allies.", 0, 0, nil, nil, nil },
        { 2, "Sunder Armor", "General Angerforge reduces the armor of a player for 30 sec, increasing the physical damage they take.", 1, 0, 15572, "ability_warrior_sunder", nil },
        { 2, "Flurry", "General Angerforge gains 30% melee haste each time he critically strikes a player.  Flurry can stack up to 3 times and lasts for 15 sec.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "General Angerforge Enrages each time he is critically struck by a melee attack.  Enrage increases the Physical damage General Angerforge inflicts by 55 and increases his melee attack speed by 30%.  Enrage lasts for 5 sec.", 1, 0, nil, "spell_shadow_unholyfrenzy", nil },
        { 0, "Intruder Alert!", "General Angerforge calls for reinforcements at 40% health remaining, summoning several Anvilrage Reservists and Anvilrage Medics to come to his aid.", 1, 33, nil, nil, nil },
        { 1, "Anvilrage Reservist", "Anvilrage Reservists assist General Angerforge.", 2, 0, nil, nil, 8755 },
        { 2, "Strike", "The Anvilrage Reservist inflicts Physical damage to a player.", 3, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Hamstring", "The Anvilrage Reservist inflicts Physical damage to a player and slows their movement speed by 60% for 10 sec.", 3, 0, nil, "ability_shockwave", nil },
        { 2, "Shoot", "The Anvilrage Reservist inflicts Physical damage to a player from range.", 3, 0, nil, "ability_marksmanship", nil },
        { 2, "Battle Shout", "The Anvilrage Reservist increases the Attack Power of nearby allies by 208 for 2 min.", 3, 0, nil, "ability_warrior_battleshout", nil },
        { 1, "Anvilrage Medic", "", 2, 0, nil, nil, 8752 },
        { 2, "Heal", "The Anvilrage Medic heals an ally.", 3, 64, nil, "spell_holy_heal", nil },
        { 2, "Prayer of Healing", "The Anvilrage Medic heals all allies within 30 yards.", 3, 64, nil, nil, nil },
        { 2, "Mind Blast", "The Anvilrage Medic inflicts Shadow damage to a player.", 3, 64, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Power Word: Fortitude", "The Anvilrage Medic increases the Stamina of an ally by 39.", 3, 128, nil, nil, nil },
        { 0, "Run Away!", "Anvilrage Medics run away from players at 15% health remaining.", 3, 0, nil, nil, nil },
    },
    stages = {
        { "Intruder Alert!", "General Angerforge calls for reinforcements at 40% health remaining, summoning several Anvilrage Reservists and Anvilrage Medics to come to his aid.", 0 },
        { "Run Away!", "Anvilrage Medics run away from players at 15% health remaining.", 2 },
    },
    sections = {
        { 2, "Sunder Armor", "General Angerforge reduces the armor of a player for 30 sec, increasing the physical damage they take.", 0, 0, 15572, "ability_warrior_sunder", nil },
        { 2, "Flurry", "General Angerforge gains 30% melee haste each time he critically strikes a player.  Flurry can stack up to 3 times and lasts for 15 sec.", 0, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "General Angerforge Enrages each time he is critically struck by a melee attack.  Enrage increases the Physical damage General Angerforge inflicts by 55 and increases his melee attack speed by 30%.  Enrage lasts for 5 sec.", 0, 0, nil, "spell_shadow_unholyfrenzy", nil },
        { 0, "Intruder Alert!", "General Angerforge calls for reinforcements at 40% health remaining, summoning several Anvilrage Reservists and Anvilrage Medics to come to his aid.", 0, 33, nil, nil, nil },
        { 1, "Anvilrage Reservist", "Anvilrage Reservists assist General Angerforge.", 1, 0, nil, nil, 8755 },
        { 2, "Strike", "The Anvilrage Reservist inflicts Physical damage to a player.", 2, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Hamstring", "The Anvilrage Reservist inflicts Physical damage to a player and slows their movement speed by 60% for 10 sec.", 2, 0, nil, "ability_shockwave", nil },
        { 2, "Shoot", "The Anvilrage Reservist inflicts Physical damage to a player from range.", 2, 0, nil, "ability_marksmanship", nil },
        { 2, "Battle Shout", "The Anvilrage Reservist increases the Attack Power of nearby allies by 208 for 2 min.", 2, 0, nil, "ability_warrior_battleshout", nil },
        { 1, "Anvilrage Medic", "", 1, 0, nil, nil, 8752 },
        { 2, "Heal", "The Anvilrage Medic heals an ally.", 2, 64, nil, "spell_holy_heal", nil },
        { 2, "Prayer of Healing", "The Anvilrage Medic heals all allies within 30 yards.", 2, 64, nil, nil, nil },
        { 2, "Mind Blast", "The Anvilrage Medic inflicts Shadow damage to a player.", 2, 64, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Power Word: Fortitude", "The Anvilrage Medic increases the Stamina of an ally by 39.", 2, 128, nil, nil, nil },
        { 0, "Run Away!", "Anvilrage Medics run away from players at 15% health remaining.", 2, 0, nil, nil, nil },
    },
}
J.BlackrockDepths["Golem Lord Argelmach"] = {
    overview = "Golem Lord Argelmach casts |cFF2959D3|Hspell:15305|h[Chain Lightning]|h|r and |cFF2959D3|Hspell:15605|h[Shock]|h|r and protects himself with |cFF2959D3|Hspell:15507|h[Lightning Shield]|h|r.",
    roles = {
        tank = { "Hold Argelmach's attention; |cFF2959D3|Hspell:15507|h[Lightning Shield]|h|r damages you when you attack him." },
        healer = { "Spread out from other players to reduce |cFF2959D3|Hspell:15305|h[Chain Lightning]|h|r damage." },
        dps = { "Dispel |cFF2959D3|Hspell:15507|h[Lightning Shield]|h|r and interrupt |cFF2959D3|Hspell:15305|h[Chain Lightning]|h|r." },
    },
    overviewTree = {
        { 1, "Golem Lord Argelmach", "Hold Argelmach's attention; |cFF2959D3|Hspell:15507|h[Lightning Shield]|h|r damages you when you attack him. Spread out from other players to reduce |cFF2959D3|Hspell:15305|h[Chain Lightning]|h|r damage. Dispel |cFF2959D3|Hspell:15507|h[Lightning Shield]|h|r and interrupt |cFF2959D3|Hspell:15305|h[Chain Lightning]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Chain Lightning", "Golem Lord Argelmach inflicts Nature damage to a player.  Chain Lightning jumps to a nearby player within 15 yards and inflicts Nature damage again.  Chain Lightning will hit up to 5 targets.", 1, 0, 15305, "spell_nature_chainlightning", nil },
        { 2, "Shock", "Golem Lord Argelmach inflicts Nature damage to a player.", 1, 0, 15605, "spell_nature_wispheal", nil },
        { 2, "Lightning Shield", "Golem Lord Argelmach surrounds himself with 3 balls of lightning.  There is a 50% chance that the Lightning Shield will retaliate against any attack players make. When retaliating, the Lightning Shield inflicts Nature damage and consumes one ball of lightning.  The Lightning Shield persists until all the balls of lightning are consumed.", 1, 128, 15507, "spell_nature_lightningshield", nil },
    },
    sections = {
        { 2, "Chain Lightning", "Golem Lord Argelmach inflicts Nature damage to a player.  Chain Lightning jumps to a nearby player within 15 yards and inflicts Nature damage again.  Chain Lightning will hit up to 5 targets.", 0, 0, 15305, "spell_nature_chainlightning", nil },
        { 2, "Shock", "Golem Lord Argelmach inflicts Nature damage to a player.", 0, 0, 15605, "spell_nature_wispheal", nil },
        { 2, "Lightning Shield", "Golem Lord Argelmach surrounds himself with 3 balls of lightning.  There is a 50% chance that the Lightning Shield will retaliate against any attack players make. When retaliating, the Lightning Shield inflicts Nature damage and consumes one ball of lightning.  The Lightning Shield persists until all the balls of lightning are consumed.", 0, 128, 15507, "spell_nature_lightningshield", nil },
    },
}
J.BlackrockDepths["Hurley Blackbreath"] = {
    overview = "Hurley Blackbreath breathes fire with |cFF2959D3|Hspell:9573|h[Flame Breath]|h|r and enters a |cFF2959D3|Hspell:14872|h[Drunken Rage]|h|r.",
    roles = {
        tank = { "Face Hurley away from the group to avoid |cFF2959D3|Hspell:9573|h[Flame Breath]|h|r." },
        healer = { "Heal the tank through |cFF2959D3|Hspell:14872|h[Drunken Rage]|h|r." },
        dps = { "Stay behind Hurley." },
    },
    overviewTree = {
        { 1, "Hurley Blackbreath", "Face Hurley away from the group to avoid |cFF2959D3|Hspell:9573|h[Flame Breath]|h|r. Heal the tank through |cFF2959D3|Hspell:14872|h[Drunken Rage]|h|r. Stay behind Hurley.", 0, 0, nil, nil, nil },
        { 2, "Flame Breath", "Hurley Blackbreath inflicts Fire damage to all players in a cone in front of him.", 1, 0, 9573, "spell_fire_fire", nil },
        { 2, "Drunken Rage", "Hurley Blackbreath increases his attack speed by 50% and his Physical damage is increased by 50%.  This effect lasts for 15 sec.", 1, 0, 14872, "spell_shadow_unholyfrenzy", nil },
    },
    sections = {
        { 2, "Flame Breath", "Hurley Blackbreath inflicts Fire damage to all players in a cone in front of him.", 0, 0, 9573, "spell_fire_fire", nil },
        { 2, "Drunken Rage", "Hurley Blackbreath increases his attack speed by 50% and his Physical damage is increased by 50%.  This effect lasts for 15 sec.", 0, 0, 14872, "spell_shadow_unholyfrenzy", nil },
    },
}
J.BlackrockDepths["Phalanx"] = {
    overview = "Phalanx strikes with |cFF2959D3|Hspell:14099|h[Mighty Blow]|h|r, slows with |cFF2959D3|Hspell:15588|h[Thunderclap]|h|r and casts |cFF2959D3|Hspell:15285|h[Fireball Volley]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:14099|h[Mighty Blow]|h|r does not throw you far." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:15285|h[Fireball Volley]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:15588|h[Thunderclap]|h|r range." },
    },
    overviewTree = {
        { 1, "Phalanx", "Fight with your back to a wall so |cFF2959D3|Hspell:14099|h[Mighty Blow]|h|r does not throw you far. Heal everyone hit by |cFF2959D3|Hspell:15285|h[Fireball Volley]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:15588|h[Thunderclap]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Mighty Blow", "Phalanx inflicts Physical damage to a player and knocks them back.", 1, 0, 14099, "inv_gauntlets_05", nil },
        { 2, "Thunderclap", "Phalanx inflicts Nature damage to all players within 10 yards.  Thunderclap slows the melee attack speed of all players it hits by 33% and reduces their movement speed by 57% for 10 sec.", 1, 0, 15588, "spell_nature_thunderclap", nil },
        { 2, "Fireball Volley", "Phalanx inflicts Fire damage to all players within 20 yards.", 1, 0, 15285, "spell_fire_flamebolt", nil },
    },
    sections = {
        { 2, "Mighty Blow", "Phalanx inflicts Physical damage to a player and knocks them back.", 0, 0, 14099, "inv_gauntlets_05", nil },
        { 2, "Thunderclap", "Phalanx inflicts Nature damage to all players within 10 yards.  Thunderclap slows the melee attack speed of all players it hits by 33% and reduces their movement speed by 57% for 10 sec.", 0, 0, 15588, "spell_nature_thunderclap", nil },
        { 2, "Fireball Volley", "Phalanx inflicts Fire damage to all players within 20 yards.", 0, 0, 15285, "spell_fire_flamebolt", nil },
    },
}
J.BlackrockDepths["Ribbly Screwspigot"] = {
    overview = "Ribbly Screwspigot is a goblin hiding in the Grim Guzzler, guarded by his bodyguards.",
    roles = {
        tank = { "Pick up Ribbly's bodyguards as well as Ribbly." },
        healer = { "Focus healing on the tank." },
        dps = { "Kill the bodyguards, then Ribbly." },
    },
    overviewTree = {
        { 1, "Ribbly Screwspigot", "Pick up Ribbly's bodyguards as well as Ribbly. Focus healing on the tank. Kill the bodyguards, then Ribbly.", 0, 0, nil, nil, nil },
        { 2, "Gouge", "", 1, 0, 12540, nil, nil },
        { 2, "Hamstring", "", 1, 0, 9080, nil, nil },
        { 2, "Gnomish Mind Control Cap", "", 1, 0, 12907, nil, nil },
    },
}
J.BlackrockDepths["Plugger Spazzring"] = {
    overview = "Plugger Spazzring carries the key to the Grim Guzzler. Angering him turns the whole bar hostile.",
    roles = {
        tank = { "Pull Plugger and any patrons he calls away from the crowded bar." },
        healer = { "Remove |cFF2959D3|Hspell:15470|h[Curse of Tongues]|h|r and dispel |cFF2959D3|Hspell:12742|h[Immolate]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:17393|h[Shadowbolt]|h|r.", "Do not anger the bar before the group is ready." },
    },
    overviewTree = {
        { 1, "Plugger Spazzring", "Pull Plugger and any patrons he calls away from the crowded bar. Remove |cFF2959D3|Hspell:15470|h[Curse of Tongues]|h|r and dispel |cFF2959D3|Hspell:12742|h[Immolate]|h|r. Interrupt |cFF2959D3|Hspell:17393|h[Shadowbolt]|h|r. Do not anger the bar before the group is ready.", 0, 0, nil, nil, nil },
        { 0, "Owner of the Grim Guzzler", "Plugger Spazzring carries the Key to the Grim Guzzler.  If players pick Plugger Spazzring's pockets he will alert all of his patrons to attack players.  This changes all of the Grim Guzzler's patrons from neutral to aggressive.", 1, 32, nil, nil, nil },
        { 2, "Shadowbolt", "Plugger Spazzring inflicts Shadow damage to a player.", 1, 0, nil, "spell_shadow_shadowbolt", nil },
        { 2, "Immolate", "Plugger Spazzring inflicts Fire damage to a player.  Immolate continues burning that player for Fire damage every 3 seconds for 21 sec.", 1, 128, nil, "spell_fire_immolation", nil },
        { 2, "Demon Armor", "Plugger Spazzring is protected by demonic energies.  Demon Armor increases Plugger Spazzring's armor, Shadow resistance, and health regeneration.", 1, 128, nil, "spell_shadow_ragingscream", nil },
        { 2, "Curse of Tongues", "Plugger Spazzring curses a player to speak in Demonic.  Players under the Curse of Tongues have their casting speed reduced by 50% for 15 sec.", 1, 260, nil, "spell_shadow_curseoftounges", nil },
        { 2, "Banish", "Plugger Spazzring banishes a player to the void.  Banished players are unable to take any actions and are immune to all attacks and spells.", 1, 128, nil, "spell_shadow_cripple", nil },
    },
    stages = {
        { "Owner of the Grim Guzzler", "Plugger Spazzring carries the Key to the Grim Guzzler.  If players pick Plugger Spazzring's pockets he will alert all of his patrons to attack players.  This changes all of the Grim Guzzler's patrons from neutral to aggressive.", 0 },
    },
    sections = {
        { 0, "Owner of the Grim Guzzler", "Plugger Spazzring carries the Key to the Grim Guzzler.  If players pick Plugger Spazzring's pockets he will alert all of his patrons to attack players.  This changes all of the Grim Guzzler's patrons from neutral to aggressive.", 0, 32, nil, nil, nil },
        { 2, "Shadowbolt", "Plugger Spazzring inflicts Shadow damage to a player.", 0, 0, nil, "spell_shadow_shadowbolt", nil },
        { 2, "Immolate", "Plugger Spazzring inflicts Fire damage to a player.  Immolate continues burning that player for Fire damage every 3 seconds for 21 sec.", 0, 128, nil, "spell_fire_immolation", nil },
        { 2, "Demon Armor", "Plugger Spazzring is protected by demonic energies.  Demon Armor increases Plugger Spazzring's armor, Shadow resistance, and health regeneration.", 0, 128, nil, "spell_shadow_ragingscream", nil },
        { 2, "Curse of Tongues", "Plugger Spazzring curses a player to speak in Demonic.  Players under the Curse of Tongues have their casting speed reduced by 50% for 15 sec.", 0, 260, nil, "spell_shadow_curseoftounges", nil },
        { 2, "Banish", "Plugger Spazzring banishes a player to the void.  Banished players are unable to take any actions and are immune to all attacks and spells.", 0, 128, nil, "spell_shadow_cripple", nil },
    },
}
J.BlackrockDepths["Ambassador Flamelash"] = {
    overview = "Ambassador Flamelash calls Burning Spirits from the runes around him. Each one that reaches him makes him stronger.",
    roles = {
        tank = { "Hold Flamelash in the middle of the room." },
        healer = { "Expect Flamelash to hit harder as Burning Spirits reach him." },
        dps = { "Kill the Burning Spirits before they reach Flamelash." },
    },
    overviewTree = {
        { 1, "Ambassador Flamelash", "Hold Flamelash in the middle of the room. Expect Flamelash to hit harder as Burning Spirits reach him. Kill the Burning Spirits before they reach Flamelash.", 0, 0, nil, nil, nil },
        { 1, "Burning Spirit", "Burning Spirits spawn at the 7 Flame Runes located around the edge of Ambassador Flamelash's room.  Burning Spirits will move toward Ambassador Flamelash and cast Burning Spirit.", 1, 32, nil, nil, 4607 },
        { 2, "Burning Spirit", "Burning Spirits will sacrifice themselves to give Burning Spirit to Ambassador Flamelash when they get within 1 yard of him.\nBurning Spirit increases the damage of Ambassador Flamelash by 30% and increases his size by 6%.  Burning Spirit stacks up to 50 charges.", 2, 0, 14744, "spell_fire_fire", nil },
        { 2, "Fire Blast", "Ambassador Flamelash inflicts 1403.3 Fire damage to players he hits in melee.", 1, 0, nil, "spell_fire_fireball", nil },
    },
    sections = {
        { 1, "Burning Spirit", "Burning Spirits spawn at the 7 Flame Runes located around the edge of Ambassador Flamelash's room.  Burning Spirits will move toward Ambassador Flamelash and cast Burning Spirit.", 0, 32, nil, nil, 4607 },
        { 2, "Burning Spirit", "Burning Spirits will sacrifice themselves to give Burning Spirit to Ambassador Flamelash when they get within 1 yard of him.\nBurning Spirit increases the damage of Ambassador Flamelash by 30% and increases his size by 6%.  Burning Spirit stacks up to 50 charges.", 1, 0, 14744, "spell_fire_fire", nil },
        { 2, "Fire Blast", "Ambassador Flamelash inflicts 1403.3 Fire damage to players he hits in melee.", 0, 0, nil, "spell_fire_fireball", nil },
    },
}
J.BlackrockDepths["The Seven"] = {
    overview = "Doom'rel calls the ghosts of the Seven to fight one at a time. Each ghost has its own style of combat, shown under Abilities.",
    roles = {
        tank = { "Pick up each ghost as it is released, and face it away from the group." },
        healer = { "Remove curses and dispel magic effects from Doom'rel and Seeth'rel." },
        dps = { "Kill each ghost quickly.", "Avoid critical hits on Anger'rel, which make him |cFF2959D3|Hspell:15716|h[Enrage]|h|r." },
    },
    overviewTree = {
        { 0, "The Seven", "Doom'rel calls upon the ghosts of his fellow dwarfs to fight players in battle.  Each ghost is called in turn, one at a time.  When the other six have been defeated, Doom'rel will join the fight.", 0, 0, nil, nil, nil },
        { 1, "Anger'rel", "Anger'rel is a shield warrior. Avoid critical melee hits on him, which make him Enrage, and save damage for after Shield Wall.", 0, 0, nil, nil, 8686 },
        { 2, "Prone to Anger", "Anger'rel enrages when players hit him with a critical melee attack.", 1, 0, nil, nil, nil },
        { 2, "Enrage", "Anger'rel deals 55 more damage and attacks 30% faster.  Enrage lasts for 5 sec.", 2, 0, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Strike", "Anger'rel inflicts Physical damage to a player with his weapon.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shield Block", "Anger'rel increases his chance to block incoming attacks by 75% for 5 sec.", 1, 0, 12169, "ability_defend", nil },
        { 2, "Sunder Armor", "Anger'rel decreases the armor of a player.  Players take additional damage while their armor is decreased.  Stacks up to 5 charges.", 1, 0, 11971, "ability_warrior_sunder", nil },
        { 2, "Shield Wall", "Anger'rel increases his defenses for 10 sec at 25% remaining health. Anger'rel takes 75% less damage while Shield Wall is active.", 1, 32, 15062, "ability_warrior_shieldwall", nil },
        { 1, "Seeth'rel", "Seeth'rel is a frost mage who roots and slows the group. Dispel Frost Nova and interrupt Frostbolt.", 0, 0, nil, nil, 8691 },
        { 2, "Frost Armor", "Seeth'rel armors herself in Frost, increasing her armor and causing melee attacks against her to inflict Chilled.", 1, 128, 12544, "spell_frost_frostarmor02", nil },
        { 2, "Chilled", "Chilled players move 30% slower and attack 25% slower for 5 sec.", 2, 128, nil, "spell_frost_frostarmor02", nil },
        { 2, "Blizzard", "Seeth'rel creates a blizzard that lasts for 10 sec.  The blizzard inflicts Frost damage to any player caught within it.", 1, 64, nil, nil, nil },
        { 2, "Frostbolt", "Seeth'rel inflicts Frost damage to a player. Frostbolt slows players it hits by 50% for 4 sec.", 1, 192, 12675, "spell_frost_frostbolt02", nil },
        { 2, "Frost Ward", "Seeth'rel protects herself from Frost damage for 1 min or until the Frost Ward has absorbed too much Frost damage.", 1, 128, 15044, "spell_frost_frostward", nil },
        { 2, "Frost Nova", "Seeth'rel inflicts Frost damage to all players within 10 yards.  Players hit by Frost Nova are immobilized for 8 sec.", 1, 128, 12674, "spell_frost_frostnova", nil },
        { 2, "Cone of Cold", "Seeth'rel inflicts Frost damage to players in a cone in front of her.  Cone of Cold slows the movement speed of players it hits by 50% for 8 sec.", 1, 128, 15244, "spell_frost_glacier", nil },
        { 1, "Dope'rel", "Dope'rel is a rogue who gouges and bleeds the tank. Burn him down quickly; Evasion makes melee attacks miss.", 0, 0, nil, nil, 8688 },
        { 2, "Dual Wield", "Dope'rel wields a dagger in each hand.", 1, 0, nil, nil, nil },
        { 2, "Sinister Strike", "Dope'rel inflicts additional Physical damage to a player with this attack.", 1, 0, 15581, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Backstab", "Dope'rel inflicts significant Physical damage to a player when attacking them from behind.", 1, 0, 15582, "ability_backstab", nil },
        { 2, "Gouge", "Dope'rel incapacitates a player with this attack.  Dope'rel can only use this ability on players who are facing him.", 1, 0, 12540, "ability_gouge", nil },
        { 2, "Rupture", "Dope'rel causes a player to bleed for Physical damage every 2 seconds for 10 sec.", 1, 0, 15583, "ability_rogue_rupture", nil },
        { 2, "Evasion", "Dope'rel gains evasion at 25% remaining health.  Evasion causes Dope'rel to dodge 50% more often for 15 sec.", 1, 32, 15087, "spell_shadow_shadowward", nil },
        { 1, "Gloom'rel", "Gloom'rel is a warrior who cleaves and hamstrings. Face him away from the group and use cooldowns during Recklessness.", 0, 0, nil, nil, 8689 },
        { 2, "Cleave", "Gloom'rel inflicts Physical damage to up to 3 players in front of him.", 1, 0, 15584, "ability_warrior_cleave", nil },
        { 2, "Mortal Strike", "Gloom'rel inflicts Physical damage to a player and reduces healing done to that player by 50% for 5 sec.", 1, 0, 13737, "ability_warrior_savageblow", nil },
        { 2, "Hamstring", "Gloom'rel slows the movement speed of a player by 60% for 10 sec.", 1, 0, 9080, "ability_shockwave", nil },
        { 2, "Crazed", "Gloom'rel sets the threat of his current target to zero at 66% health remaining and 33% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Recklessness", "Gloom'rel gains Recklessness at 25% health remaining, this effect lasts for 15 sec.\nRecklessness increases Gloom'rel's chances of scoring a critical strike by 100%.\nRecklessness decreases Gloom'rel armor by 35%.\nRecklessness makes Gloom'rel immune to fear.", 1, 36, 13847, "ability_criticalstrike", nil },
        { 1, "Vile'rel", "Vile'rel is a priest who heals and shields the other ghosts. Interrupt his heals.", 0, 0, nil, nil, 8692 },
        { 2, "Heal", "Vile'rel heals himself or one of his allies.", 1, 64, 15586, "spell_holy_heal", nil },
        { 2, "Prayer of Healing", "Vile'rel heals himself and any of his allies within 30 yards.", 1, 64, nil, nil, nil },
        { 2, "Power Word: Shield", "Vile'rel protects himself or an ally from further damage.  Shielded targets will not have their spellcasting interrupted.  Power Word: Shield persists for 30 sec or until it has absorbed too much damage.", 1, 0, 11974, "spell_holy_powerwordshield", nil },
        { 2, "Mind Blast", "Vile'rel inflicts Shadow damage to a player.", 1, 64, 15587, "spell_shadow_unholyfrenzy", nil },
        { 1, "Hate'rel", "Hate'rel shields herself with Shadow Shield and strikes faster with Flurry. Dispel her shield.", 0, 0, nil, nil, 8690 },
        { 2, "Shadow Bolt", "Hate'rel inflicts Shadow damage to a player.", 1, 64, 15232, "spell_shadow_shadowbolt", nil },
        { 2, "Strike", "Hate'rel inflicts additional Physical damage to a player with her weapon.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shadow Shield", "Hate'rel surrounds herself in a dark shield, absorbing up to 200 damage for 30 sec.", 1, 128, 12040, "spell_shadow_antishadow", nil },
        { 2, "Flurry", "Hate'rel gains 30% melee haste each time she critically strikes a player.  Flurry can stack up to 3 times and lasts for 15 sec.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 1, "Doom'rel", "Doom'rel joins after the other six fall, summoning Voidwalkers to aid him. Remove his curses and interrupt Shadow Bolt Volley.", 0, 0, nil, nil, 8687 },
        { 1, "Voidwalkers", "Doom'rel summons three Voidwalkers to aid him in battle.", 1, 1, nil, nil, 1132 },
        { 2, "Banish", "Doom'rel banishes a player to the void. Banished players cannot move or take actions, and other players and monsters cannot interact with them.  Banish lasts for 15 sec.", 1, 192, 8994, "spell_shadow_cripple", nil },
        { 2, "Curse of Weakness", "Doom'rel curses a player, reducing their Physical damage done for 2 min.", 1, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 2, "Demon Armor", "Doom'rel is protected by demonic energies.  Demon Armor increases Doom'rel's armor, Shadow Resistance, and health regeneration.", 1, 128, 13787, "spell_shadow_ragingscream", nil },
        { 2, "Immolate", "Doom'rel inflicts Fire damage to a player.  Immolate continues to inflict Fire damage to that player every 3 seconds for 21 sec.", 1, 128, 12742, "spell_fire_immolation", nil },
        { 2, "Shadow Bolt Volley", "Doom'rel inflicts Shadow damage to all players within 30 yards.", 1, 64, 15245, "spell_shadow_shadowbolt", nil },
    },
    stages = {
        { "The Seven", "Doom'rel calls upon the ghosts of his fellow dwarfs to fight players in battle.  Each ghost is called in turn, one at a time.  When the other six have been defeated, Doom'rel will join the fight.", 0 },
    },
    sections = {
        { 0, "The Seven", "Doom'rel calls upon the ghosts of his fellow dwarfs to fight players in battle.  Each ghost is called in turn, one at a time.  When the other six have been defeated, Doom'rel will join the fight.", 0, 0, nil, nil, nil },
        { 1, "Anger'rel", "", 0, 0, nil, nil, 8686 },
        { 2, "Prone to Anger", "Anger'rel enrages when players hit him with a critical melee attack.", 1, 0, nil, nil, nil },
        { 2, "Enrage", "Anger'rel deals 55 more damage and attacks 30% faster.  Enrage lasts for 5 sec.", 2, 0, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Strike", "Anger'rel inflicts Physical damage to a player with his weapon.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shield Block", "Anger'rel increases his chance to block incoming attacks by 75% for 5 sec.", 1, 0, 12169, "ability_defend", nil },
        { 2, "Sunder Armor", "Anger'rel decreases the armor of a player.  Players take additional damage while their armor is decreased.  Stacks up to 5 charges.", 1, 0, 11971, "ability_warrior_sunder", nil },
        { 2, "Shield Wall", "Anger'rel increases his defenses for 10 sec at 25% remaining health. Anger'rel takes 75% less damage while Shield Wall is active.", 1, 32, 15062, "ability_warrior_shieldwall", nil },
        { 1, "Seeth'rel", "", 0, 0, nil, nil, 8691 },
        { 2, "Frost Armor", "Seeth'rel armors herself in Frost, increasing her armor and causing melee attacks against her to inflict Chilled.", 1, 128, 12544, "spell_frost_frostarmor02", nil },
        { 2, "Chilled", "Chilled players move 30% slower and attack 25% slower for 5 sec.", 2, 128, nil, "spell_frost_frostarmor02", nil },
        { 2, "Blizzard", "Seeth'rel creates a blizzard that lasts for 10 sec.  The blizzard inflicts Frost damage to any player caught within it.", 1, 64, nil, nil, nil },
        { 2, "Frostbolt", "Seeth'rel inflicts Frost damage to a player. Frostbolt slows players it hits by 50% for 4 sec.", 1, 192, 12675, "spell_frost_frostbolt02", nil },
        { 2, "Frost Ward", "Seeth'rel protects herself from Frost damage for 1 min or until the Frost Ward has absorbed too much Frost damage.", 1, 128, 15044, "spell_frost_frostward", nil },
        { 2, "Frost Nova", "Seeth'rel inflicts Frost damage to all players within 10 yards.  Players hit by Frost Nova are immobilized for 8 sec.", 1, 128, 12674, "spell_frost_frostnova", nil },
        { 2, "Cone of Cold", "Seeth'rel inflicts Frost damage to players in a cone in front of her.  Cone of Cold slows the movement speed of players it hits by 50% for 8 sec.", 1, 128, 15244, "spell_frost_glacier", nil },
        { 1, "Dope'rel", "", 0, 0, nil, nil, 8688 },
        { 2, "Dual Wield", "Dope'rel wields a dagger in each hand.", 1, 0, nil, nil, nil },
        { 2, "Sinister Strike", "Dope'rel inflicts additional Physical damage to a player with this attack.", 1, 0, 15581, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Backstab", "Dope'rel inflicts significant Physical damage to a player when attacking them from behind.", 1, 0, 15582, "ability_backstab", nil },
        { 2, "Gouge", "Dope'rel incapacitates a player with this attack.  Dope'rel can only use this ability on players who are facing him.", 1, 0, 12540, "ability_gouge", nil },
        { 2, "Rupture", "Dope'rel causes a player to bleed for Physical damage every 2 seconds for 10 sec.", 1, 0, 15583, "ability_rogue_rupture", nil },
        { 2, "Evasion", "Dope'rel gains evasion at 25% remaining health.  Evasion causes Dope'rel to dodge 50% more often for 15 sec.", 1, 32, 15087, "spell_shadow_shadowward", nil },
        { 1, "Gloom'rel", "", 0, 0, nil, nil, 8689 },
        { 2, "Cleave", "Gloom'rel inflicts Physical damage to up to 3 players in front of him.", 1, 0, 15584, "ability_warrior_cleave", nil },
        { 2, "Mortal Strike", "Gloom'rel inflicts Physical damage to a player and reduces healing done to that player by 50% for 5 sec.", 1, 0, 13737, "ability_warrior_savageblow", nil },
        { 2, "Hamstring", "Gloom'rel slows the movement speed of a player by 60% for 10 sec.", 1, 0, 9080, "ability_shockwave", nil },
        { 2, "Crazed", "Gloom'rel sets the threat of his current target to zero at 66% health remaining and 33% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Recklessness", "Gloom'rel gains Recklessness at 25% health remaining, this effect lasts for 15 sec.\nRecklessness increases Gloom'rel's chances of scoring a critical strike by 100%.\nRecklessness decreases Gloom'rel armor by 35%.\nRecklessness makes Gloom'rel immune to fear.", 1, 36, 13847, "ability_criticalstrike", nil },
        { 1, "Vile'rel", "", 0, 0, nil, nil, 8692 },
        { 2, "Heal", "Vile'rel heals himself or one of his allies.", 1, 64, 15586, "spell_holy_heal", nil },
        { 2, "Prayer of Healing", "Vile'rel heals himself and any of his allies within 30 yards.", 1, 64, nil, nil, nil },
        { 2, "Power Word: Shield", "Vile'rel protects himself or an ally from further damage.  Shielded targets will not have their spellcasting interrupted.  Power Word: Shield persists for 30 sec or until it has absorbed too much damage.", 1, 0, 11974, "spell_holy_powerwordshield", nil },
        { 2, "Mind Blast", "Vile'rel inflicts Shadow damage to a player.", 1, 64, 15587, "spell_shadow_unholyfrenzy", nil },
        { 1, "Hate'rel", "", 0, 0, nil, nil, 8690 },
        { 2, "Shadow Bolt", "Hate'rel inflicts Shadow damage to a player.", 1, 64, 15232, "spell_shadow_shadowbolt", nil },
        { 2, "Strike", "Hate'rel inflicts additional Physical damage to a player with her weapon.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 2, "Shadow Shield", "Hate'rel surrounds herself in a dark shield, absorbing up to 200 damage for 30 sec.", 1, 128, 12040, "spell_shadow_antishadow", nil },
        { 2, "Flurry", "Hate'rel gains 30% melee haste each time she critically strikes a player.  Flurry can stack up to 3 times and lasts for 15 sec.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 1, "Doom'rel", "", 0, 0, nil, nil, 8687 },
        { 1, "Voidwalkers", "Doom'rel summons three Voidwalkers to aid him in battle.", 1, 1, nil, nil, 1132 },
        { 2, "Banish", "Doom'rel banishes a player to the void. Banished players cannot move or take actions, and other players and monsters cannot interact with them.  Banish lasts for 15 sec.", 1, 192, 8994, "spell_shadow_cripple", nil },
        { 2, "Curse of Weakness", "Doom'rel curses a player, reducing their Physical damage done for 2 min.", 1, 256, 12493, "spell_shadow_curseofmannoroth", nil },
        { 2, "Demon Armor", "Doom'rel is protected by demonic energies.  Demon Armor increases Doom'rel's armor, Shadow Resistance, and health regeneration.", 1, 128, 13787, "spell_shadow_ragingscream", nil },
        { 2, "Immolate", "Doom'rel inflicts Fire damage to a player.  Immolate continues to inflict Fire damage to that player every 3 seconds for 21 sec.", 1, 128, 12742, "spell_fire_immolation", nil },
        { 2, "Shadow Bolt Volley", "Doom'rel inflicts Shadow damage to all players within 30 yards.", 1, 64, 15245, "spell_shadow_shadowbolt", nil },
    },
}
J.BlackrockDepths["Magmus"] = {
    overview = "Magmus uses |cFF2959D3|Hspell:24375|h[War Stomp]|h|r and blasts nearby players with |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r. The statues in the room breathe fire on the group.",
    roles = {
        tank = { "Hold Magmus near the door away from the statues." },
        healer = { "Heal through |cFF2959D3|Hspell:24375|h[War Stomp]|h|r and |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:24375|h[War Stomp]|h|r range." },
    },
    overviewTree = {
        { 1, "Magmus", "Hold Magmus near the door away from the statues. Heal through |cFF2959D3|Hspell:24375|h[War Stomp]|h|r and |cFF2959D3|Hspell:13900|h[Fiery Burst]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:24375|h[War Stomp]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "War Stomp", "Magmus inflicts Physical damage to all players within 5 yards and knocks them away.  Players hit by War Stomp are stunned for 8 sec.", 1, 0, 24375, "ability_bullrush", nil },
        { 2, "Fiery Burst", "Magmus inflicts fire damage to all players within a selected area 20 yards in diameter.", 1, 0, 13900, "spell_fire_firebolt", nil },
    },
    sections = {
        { 2, "War Stomp", "Magmus inflicts Physical damage to all players within 5 yards and knocks them away.  Players hit by War Stomp are stunned for 8 sec.", 0, 0, 24375, "ability_bullrush", nil },
        { 2, "Fiery Burst", "Magmus inflicts fire damage to all players within a selected area 20 yards in diameter.", 0, 0, 13900, "spell_fire_firebolt", nil },
    },
}
J.BlackrockDepths["Emperor Dagran Thaurissan"] = {
    overview = "Emperor Dagran Thaurissan fights alongside Princess Moira Bronzebeard, who heals him.",
    roles = {
        tank = { "Hold Thaurissan's attention; |cFF2959D3|Hspell:17492|h[Hand of Thaurissan]|h|r stuns players." },
        healer = { "Heal through |cFF2959D3|Hspell:15636|h[Avatar of Flame]|h|r and |cFF2959D3|Hspell:17492|h[Hand of Thaurissan]|h|r." },
        dps = { "Interrupt Moira's |cFF2959D3|Hspell:15586|h[Heal]|h|r and dispel her |cFF2959D3|Hspell:10929|h[Renew]|h|r.", "Don't kill Moira if you are on a quest to save her." },
    },
    overviewTree = {
        { 1, "Emperor Dagran Thaurissan", "Thaurissan stuns players with Hand of Thaurissan and burns everyone with Avatar of Flame. Keep him facing away from the group.", 0, 0, nil, nil, 8807 },
        { 2, "Avatar of Flame", "Emperor Dagran Thaurissan becomes an Avatar of Flame for 10 sec.  The Avatar of Flame is immune to all magic and inflicts Fire damage whenever he strikes a player in melee combat.", 1, 0, 15636, "spell_fire_incinerate", nil },
        { 2, "Ironfoe", "Emperor Dagran Thaurissan carries the mighty hammer, Ironfoe.  Emperor Dagran Thaurissan's melee attacks have a chance to trigger 3 extra attacks and increase his critical strike chance by 10% for 5 sec.", 1, 0, 15642, "spell_holy_auraoflight", nil },
        { 2, "Hand of Thaurissan", "Emperor Dagran Thaurissan inflicts Fire damage to a player and stuns them for 5 sec.", 1, 0, 17492, "spell_fire_fireball", nil },
        { 1, "Princess Moira Bronzebeard", "Moira heals the Emperor. Interrupt her Heal and dispel Renew. Don't kill Moira if you are on a quest to save her.", 0, 0, nil, nil, 8705 },
        { 2, "Heal", "Princess Moira Bronzebeard calls upon Holy magic to heal an ally.", 1, 64, 15586, "spell_holy_heal", nil },
        { 2, "Renew", "Princess Moira Bronzebeard renews an ally, healing them every 3 sec. for 20 sec.", 1, 192, 10929, "spell_holy_renew", nil },
        { 2, "Mind Blast", "Princess Moira Bronzebeard blasts a player's mind, inflicting Shadow damage.", 1, 64, 15587, "spell_shadow_unholyfrenzy", nil },
    },
    sections = {
        { 2, "Avatar of Flame", "Emperor Dagran Thaurissan becomes an Avatar of Flame for 10 sec.  The Avatar of Flame is immune to all magic and inflicts Fire damage whenever he strikes a player in melee combat.", 0, 0, 15636, "spell_fire_incinerate", nil },
        { 2, "Ironfoe", "Emperor Dagran Thaurissan carries the mighty hammer, Ironfoe.  Emperor Dagran Thaurissan's melee attacks have a chance to trigger 3 extra attacks and increase his critical strike chance by 10% for 5 sec.", 0, 0, 15642, "spell_holy_auraoflight", nil },
        { 2, "Hand of Thaurissan", "Emperor Dagran Thaurissan inflicts Fire damage to a player and stuns them for 5 sec.", 0, 0, 17492, "spell_fire_fireball", nil },
        { 1, "Princess Moira Bronzebeard", "", 0, 0, nil, nil, 8705 },
        { 2, "Heal", "Princess Moira Bronzebeard calls upon Holy magic to heal an ally.", 1, 64, 15586, "spell_holy_heal", nil },
        { 2, "Renew", "Princess Moira Bronzebeard renews an ally, healing them every 3 sec. for 20 sec.", 1, 192, 10929, "spell_holy_renew", nil },
        { 2, "Mind Blast", "Princess Moira Bronzebeard blasts a player's mind, inflicting Shadow damage.", 1, 64, 15587, "spell_shadow_unholyfrenzy", nil },
    },
}

J.AlcazPrison = J.AlcazPrison or {}
J.AlcazPrison["Blazeroar"] = {
    overview = "Blazeroar is the warden of Alcaz Prison.",
    roles = {
        tank = { "Hold Blazeroar's attention and face it away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Blazeroar." },
    },
    overviewTree = {
        { 1, "Blazeroar", "Hold Blazeroar's attention and face it away from the group. Focus healing on the tank. Attack from behind Blazeroar.", 0, 0, nil, nil, nil },
        { 2, "Reveal Form", "", 1, 0, 1275847, nil, nil },
        { 2, "Searing Scales", "", 1, 0, 1271604, nil, nil },
        { 2, "Flame Breath", "", 1, 0, 9573, nil, nil },
        { 2, "Flamestrike", "", 1, 0, 18399, nil, nil },
        { 2, "Fireball", "", 1, 0, 12466, nil, nil },
        { 2, "Fear", "", 1, 0, 1271593, nil, nil },
        { 2, "Thrash", "", 1, 0, 3391, nil, nil },
        { 2, "Enrage", "", 1, 0, 15716, nil, nil },
    },
}

J.AlcazPrison["Zarla Ober"] = {
    overview = "Zarla Ober is one of the bosses of Alcaz Prison.",
    roles = {
        tank = { "Hold Zarla Ober's attention and face her away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Zarla Ober." },
    },
    overviewTree = {
        { 1, "Zarla Ober", "Hold Zarla Ober's attention and face her away from the group. Focus healing on the tank. Attack from behind Zarla Ober.", 0, 0, nil, nil, nil },
    },
}

J.LowerBlackrockSpire = J.LowerBlackrockSpire or {}
J.LowerBlackrockSpire["Highlord Omokk"] = {
    overview = "Highlord Omokk throws players with |cFF2959D3|Hspell:10101|h[Knock Away]|h|r and goes into a |cFF2959D3Frenzy|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you off the ledge." },
        healer = { "Heal the tank through |cFF2959D3Frenzy|r." },
        dps = { "Burn Omokk quickly once he enters |cFF2959D3Frenzy|r." },
    },
    overviewTree = {
        { 1, "Highlord Omokk", "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you off the ledge. Heal the tank through |cFF2959D3Frenzy|r. Burn Omokk quickly once he enters |cFF2959D3Frenzy|r.", 0, 0, nil, nil, nil },
        { 2, "Knock Away", "Highlord Omokk inflicts Physical damage to his current target, knocking them away.", 1, 1, 10101, "inv_gauntlets_05", nil },
        { 2, "Frenzy", "When Highlord Omokk reaches 50% remaining health, he goes into a frenzy, increasing his attack speed by 50%.", 1, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Knock Away", "Highlord Omokk inflicts Physical damage to his current target, knocking them away.", 0, 1, 10101, "inv_gauntlets_05", nil },
        { 2, "Frenzy", "When Highlord Omokk reaches 50% remaining health, he goes into a frenzy, increasing his attack speed by 50%.", 0, 0, nil, nil, nil },
    },
}
J.LowerBlackrockSpire["Shadow Hunter Vosh'gajin"] = {
    overview = "Shadow Hunter Vosh'gajin turns players into frogs with |cFF2959D3|Hspell:16097|h[Hex]|h|r and curses them with |cFF2959D3|Hspell:16098|h[Curse of Blood]|h|r.",
    roles = {
        tank = { "Hold Vosh'gajin's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:16097|h[Hex]|h|r and remove |cFF2959D3|Hspell:16098|h[Curse of Blood]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:16097|h[Hex]|h|r." },
    },
    overviewTree = {
        { 1, "Shadow Hunter Vosh'gajin", "Hold Vosh'gajin's attention. Dispel |cFF2959D3|Hspell:16097|h[Hex]|h|r and remove |cFF2959D3|Hspell:16098|h[Curse of Blood]|h|r. Interrupt |cFF2959D3|Hspell:16097|h[Hex]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Hex", "Shadow Hunter Vosh'gajin transforms a random player into a frog, rendering them unable to attack or cast spells for 10 sec.", 1, 128, 16097, "spell_nature_polymorph", nil },
        { 2, "Curse of Blood", "Shadow Hunter Vosh'gajin curses all players within 10 yards, increasing their physical damage taken by 90 for 10 min.", 1, 320, 16098, "spell_shadow_ritualofsacrifice", nil },
    },
    sections = {
        { 2, "Hex", "Shadow Hunter Vosh'gajin transforms a random player into a frog, rendering them unable to attack or cast spells for 10 sec.", 0, 128, 16097, "spell_nature_polymorph", nil },
        { 2, "Curse of Blood", "Shadow Hunter Vosh'gajin curses all players within 10 yards, increasing their physical damage taken by 90 for 10 min.", 0, 320, 16098, "spell_shadow_ritualofsacrifice", nil },
    },
}
J.LowerBlackrockSpire["War Master Voone"] = {
    overview = "War Master Voone changes his fighting stance at 65% and 40% health, becoming more dangerous each time.",
    roles = {
        tank = { "Use cooldowns for the final stage at 40% health." },
        healer = { "Heal the targets of |cFF2959D3|Hspell:16075|h[Throw Axe]|h|r as Voone changes stance." },
        dps = { "After 40% health, |cFF2959D3|Hspell:15615|h[Pummel]|h|r interrupts random players; time important casts carefully." },
    },
    overviewTree = {
        { 1, "War Master Voone", "Use cooldowns for the final stage at 40% health. Heal the targets of |cFF2959D3|Hspell:16075|h[Throw Axe]|h|r as Voone changes stance. After 40% health, |cFF2959D3|Hspell:15615|h[Pummel]|h|r interrupts random players; time important casts carefully.", 0, 0, nil, nil, nil },
        { 0, "Stage One: The Thrasher", "War Master Voone attacks quickly, assaulting his enemies relentlessly.", 1, 0, nil, nil, nil },
        { 2, "Thrash", "War Maser Voone thrashes at his current target, attacking 2 additional times.", 2, 0, 3391, "ability_ghoulfrenzy", nil },
        { 2, "Throw Axe", "When War Master Voone changes his stance he hurls a massive axe at a random player, inflicting 1750 Physical damage and stunning them from 2 sec.", 2, 0, 16075, "inv_axe_08", nil },
        { 0, "Stage Two: The Brawler", "When War Master Voone reaches 65% remaining health, he changes his stance, attacking with more ferocity.", 1, 0, nil, nil, nil },
        { 2, "Cleave", "War Master Voone inflicts Physical damage to his current target and their nearest allies, affecting up to 3 targets.", 2, 0, 15754, "ability_warrior_cleave", nil },
        { 2, "Mortal Strike", "War Master Voone inflicts Physical damage to his current target, reducing the effectiveness of their healing received by 50% for 5 sec.", 2, 0, 15708, "ability_warrior_savageblow", nil },
        { 0, "Stage Three: The War Master", "When War Master Voone reaches 40% remaining health, he begins his final assault, holding nothing back.", 1, 0, nil, nil, nil },
        { 2, "Snap Kick", "War Master Voone kicks his current target, inflicting Physical damage and stunning them for 2 sec.", 2, 0, 15618, "ability_kick", nil },
        { 2, "Uppercut", "War Master Voone uppercuts his current target, inflicting Physical damage and knocking them away.", 2, 0, 10966, "inv_gauntlets_05", nil },
        { 2, "Pummel", "War Master Voone pummels a random player, inflicting Physical damage and interrupting spell casting for 5 sec.", 2, 0, 15615, "inv_gauntlets_04", nil },
    },
    stages = {
        { "Stage One: The Thrasher", "War Master Voone attacks quickly, assaulting his enemies relentlessly.", 0 },
        { "Stage Two: The Brawler", "When War Master Voone reaches 65% remaining health, he changes his stance, attacking with more ferocity.", 0 },
        { "Stage Three: The War Master", "When War Master Voone reaches 40% remaining health, he begins his final assault, holding nothing back.", 0 },
    },
    sections = {
        { 0, "Stage One: The Thrasher", "War Master Voone attacks quickly, assaulting his enemies relentlessly.", 0, 0, nil, nil, nil },
        { 2, "Thrash", "War Maser Voone thrashes at his current target, attacking 2 additional times.", 1, 0, 3391, "ability_ghoulfrenzy", nil },
        { 2, "Throw Axe", "When War Master Voone changes his stance he hurls a massive axe at a random player, inflicting 1750 Physical damage and stunning them from 2 sec.", 1, 0, 16075, "inv_axe_08", nil },
        { 0, "Stage Two: The Brawler", "When War Master Voone reaches 65% remaining health, he changes his stance, attacking with more ferocity.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "War Master Voone inflicts Physical damage to his current target and their nearest allies, affecting up to 3 targets.", 1, 0, 15754, "ability_warrior_cleave", nil },
        { 2, "Mortal Strike", "War Master Voone inflicts Physical damage to his current target, reducing the effectiveness of their healing received by 50% for 5 sec.", 1, 0, 15708, "ability_warrior_savageblow", nil },
        { 0, "Stage Three: The War Master", "When War Master Voone reaches 40% remaining health, he begins his final assault, holding nothing back.", 0, 0, nil, nil, nil },
        { 2, "Snap Kick", "War Master Voone kicks his current target, inflicting Physical damage and stunning them for 2 sec.", 1, 0, 15618, "ability_kick", nil },
        { 2, "Uppercut", "War Master Voone uppercuts his current target, inflicting Physical damage and knocking them away.", 1, 0, 10966, "inv_gauntlets_05", nil },
        { 2, "Pummel", "War Master Voone pummels a random player, inflicting Physical damage and interrupting spell casting for 5 sec.", 1, 0, 15615, "inv_gauntlets_04", nil },
    },
}
J.LowerBlackrockSpire["Mor Grayhoof"] = {
    overview = "Mor Grayhoof shifts between |cFF2959D3|Hspell:27543|h[Bear Form]|h|r, |cFF2959D3|Hspell:27545|h[Cat Form]|h|r and |cFF2959D3|Hspell:27546|h[Faerie Dragon Form]|h|r, fighting differently in each.",
    roles = {
        tank = { "Expect heavy melee damage in |cFF2959D3|Hspell:27543|h[Bear Form]|h|r and |cFF2959D3|Hspell:27545|h[Cat Form]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:27530|h[Hurricane]|h|r and |cFF2959D3|Hspell:27557|h[Ferocious Bite]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:27530|h[Hurricane]|h|r." },
    },
    overviewTree = {
        { 1, "Mor Grayhoof", "Expect heavy melee damage in |cFF2959D3|Hspell:27543|h[Bear Form]|h|r and |cFF2959D3|Hspell:27545|h[Cat Form]|h|r. Heal through |cFF2959D3|Hspell:27530|h[Hurricane]|h|r and |cFF2959D3|Hspell:27557|h[Ferocious Bite]|h|r. Move out of |cFF2959D3|Hspell:27530|h[Hurricane]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Faerie Dragon Form", "", 1, 0, 27546, "spell_nature_forceofnature", nil },
        { 2, "Bear Form", "Shapeshifts into a bear for 10 sec., increasing armor and hit points, as well as allowing the use of various bear abilities.", 1, 0, 27543, "ability_racial_bearform", nil },
        { 2, "Cat Form", "", 1, 0, 27545, "ability_racial_bearform", nil },
        { 2, "Swipe", "", 1, 0, 27554, "inv_misc_monsterclaw_03", nil },
        { 2, "Shred", "", 1, 0, 27555, "ability_druid_disembowel", nil },
        { 2, "Ferocious Bite", "", 1, 0, 27557, "ability_druid_ferociousbite", nil },
        { 2, "Hurricane", "Mor Grayhoof creates a violent storm in the target area causing 500 Nature damage to players every 1 sec, and increasing the time between the attacks of players by 67%. Lasts 10 sec. Druid must channel to maintain the spell.", 1, 0, 27530, "spell_nature_cyclone", nil },
    },
}
J.LowerBlackrockSpire["Mother Smolderweb"] = {
    overview = "Mother Smolderweb stuns players with |cFF2959D3|Hspell:16104|h[Crystallize]|h|r and poisons them with |cFF2959D3|Hspell:16468|h[Mother's Milk]|h|r, calling Spire Spiderlings.",
    roles = {
        tank = { "Pick up the Spire Spiderlings." },
        healer = { "Dispel |cFF2959D3|Hspell:16104|h[Crystallize]|h|r and cure |cFF2959D3|Hspell:16468|h[Mother's Milk]|h|r." },
        dps = { "Kill the Spire Spiderlings quickly." },
    },
    overviewTree = {
        { 1, "Mother Smolderweb", "Pick up the Spire Spiderlings. Dispel |cFF2959D3|Hspell:16104|h[Crystallize]|h|r and cure |cFF2959D3|Hspell:16468|h[Mother's Milk]|h|r. Kill the Spire Spiderlings quickly.", 0, 0, nil, nil, nil },
        { 2, "Crystallize", "Mother Smolderweb stuns all players in front of her for 6 sec.", 1, 128, 16104, "spell_shadow_teleport", nil },
        { 2, "Mother's Milk", "Mother Smolderweb poisons a random player, causing them and any allies within 30 yards of them to become immobilized periodically.", 1, 512, 16468, "ability_creature_poison_02", nil },
        { 2, "Summon Spire Spiderling", "Upon death, three Spire Spiderlings are released from Mother Smolderweb's corpse.", 1, 0, 16103, "spell_frost_frostshock", nil },
        { 1, "Spire Spiderling", "A small spiderling of Smolderweb's brood.", 2, 0, nil, nil, 9756 },
    },
    sections = {
        { 2, "Crystallize", "Mother Smolderweb stuns all players in front of her for 6 sec.", 0, 128, 16104, "spell_shadow_teleport", nil },
        { 2, "Mother's Milk", "Mother Smolderweb poisons a random player, causing them and any allies within 30 yards of them to become immobilized periodically.", 0, 512, 16468, "ability_creature_poison_02", nil },
        { 2, "Summon Spire Spiderling", "Upon death, three Spire Spiderlings are released from Mother Smolderweb's corpse.", 0, 0, 16103, "spell_frost_frostshock", nil },
        { 1, "Spire Spiderling", "A small spiderling of Smolderweb's brood.", 1, 0, nil, nil, 9756 },
    },
}
J.LowerBlackrockSpire["Urok Doomhowl"] = {
    overview = "Urok Doomhowl is summoned by the challenge banner, fearing players with |cFF2959D3|Hspell:16508|h[Intimidating Roar]|h|r.",
    roles = {
        tank = { "Taunt Urok back after |cFF2959D3|Hspell:16508|h[Intimidating Roar]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:16509|h[Rend]|h|r on the tank." },
        dps = { "Kill Urok's ogre minions before Urok himself." },
    },
    overviewTree = {
        { 1, "Urok Doomhowl", "Taunt Urok back after |cFF2959D3|Hspell:16508|h[Intimidating Roar]|h|r. Heal through |cFF2959D3|Hspell:16509|h[Rend]|h|r on the tank. Kill Urok's ogre minions before Urok himself.", 0, 0, nil, nil, nil },
        { 2, "Intimidating Roar", "Urok Doomhowl roars, causing all players within 8 yards to flee in fear for 8 sec.", 1, 0, 16508, "ability_golemthunderclap", nil },
        { 2, "Rend", "Urok Doomhowl rends his current target, inflicting Physical damage every 3 seconds.", 1, 0, 16509, "ability_gouge", nil },
        { 2, "Strike", "Urok Doomhowl strikes his current target, inflicting Physical damage.", 1, 0, 15580, "ability_rogue_ambush", nil },
    },
    sections = {
        { 2, "Intimidating Roar", "Urok Doomhowl roars, causing all players within 8 yards to flee in fear for 8 sec.", 0, 0, 16508, "ability_golemthunderclap", nil },
        { 2, "Rend", "Urok Doomhowl rends his current target, inflicting Physical damage every 3 seconds.", 0, 0, 16509, "ability_gouge", nil },
        { 2, "Strike", "Urok Doomhowl strikes his current target, inflicting Physical damage.", 0, 0, 15580, "ability_rogue_ambush", nil },
    },
}
J.LowerBlackrockSpire["Quartermaster Zigris"] = {
    overview = "Quartermaster Zigris shoots from range, traps players with |cFF2959D3|Hspell:15609|h[Hooked Net]|h|r, throws |cFF2959D3|Hspell:16497|h[Stun Bomb]|h|rs and drinks healing potions.",
    roles = {
        tank = { "Line of sight Zigris to pull him into melee." },
        healer = { "Heal players hit by |cFF2959D3|Hspell:16497|h[Stun Bomb]|h|r." },
        dps = { "Burn Zigris before he can |cFF2959D3|Hspell:15504|h[Drink Healing Potion]|h|r." },
    },
    overviewTree = {
        { 1, "Quartermaster Zigris", "Line of sight Zigris to pull him into melee. Heal players hit by |cFF2959D3|Hspell:16497|h[Stun Bomb]|h|r. Burn Zigris before he can |cFF2959D3|Hspell:15504|h[Drink Healing Potion]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Hooked Net", "Quartermast Zigris throws a net, inflicting Physical damage and immobilizing a random player for 10 sec.", 1, 0, 15609, "ability_ensnare", nil },
        { 2, "Drink Healing Potion", "Quartermast Zigris drinks a healing potion, healing himself.", 1, 0, 15504, "spell_holy_heal", nil },
        { 2, "Stun Bomb", "Quartermaster Zigris hurls a bomb at a random player, inflicting Fire damage to all players in a 5 yard area and stunning them for 5 sec.", 1, 0, 16497, "spell_fire_selfdestruct", nil },
        { 2, "Shoot", "Quartermaster Zigris shoots at his current target when they are not within melee range, inflicting Physical damage.", 1, 0, nil, "ability_marksmanship", nil },
    },
    sections = {
        { 2, "Hooked Net", "Quartermast Zigris throws a net, inflicting Physical damage and immobilizing a random player for 10 sec.", 0, 0, 15609, "ability_ensnare", nil },
        { 2, "Drink Healing Potion", "Quartermast Zigris drinks a healing potion, healing himself.", 0, 0, 15504, "spell_holy_heal", nil },
        { 2, "Stun Bomb", "Quartermaster Zigris hurls a bomb at a random player, inflicting Fire damage to all players in a 5 yard area and stunning them for 5 sec.", 0, 0, 16497, "spell_fire_selfdestruct", nil },
        { 2, "Shoot", "Quartermaster Zigris shoots at his current target when they are not within melee range, inflicting Physical damage.", 0, 0, nil, "ability_marksmanship", nil },
    },
}
J.LowerBlackrockSpire["Halycon"] = {
    overview = "Halycon is a worg matriarch who |cFF2959D3|Hspell:3391|h[Thrash]|h|res and bleeds her target with |cFF2959D3|Hspell:13443|h[Rend]|h|r.",
    roles = {
        tank = { "Use cooldowns if |cFF2959D3|Hspell:3391|h[Thrash]|h|r hits several times in a row." },
        healer = { "Heal through |cFF2959D3|Hspell:13443|h[Rend]|h|r on the tank." },
        dps = { "Attack from behind Halycon." },
    },
    overviewTree = {
        { 1, "Halycon", "Use cooldowns if |cFF2959D3|Hspell:3391|h[Thrash]|h|r hits several times in a row. Heal through |cFF2959D3|Hspell:13443|h[Rend]|h|r on the tank. Attack from behind Halycon.", 0, 0, nil, nil, nil },
        { 2, "Thrash", "Halycon thrashes at her current target, attacking 2 additional times.", 1, 0, 3391, "ability_ghoulfrenzy", nil },
        { 2, "Rend", "Halycon rends her current target, inflicting Physical damage every 3 seconds.", 1, 0, 13443, "ability_gouge", nil },
    },
    sections = {
        { 2, "Thrash", "Halycon thrashes at her current target, attacking 2 additional times.", 0, 0, 3391, "ability_ghoulfrenzy", nil },
        { 2, "Rend", "Halycon rends her current target, inflicting Physical damage every 3 seconds.", 0, 0, 13443, "ability_gouge", nil },
    },
}
J.LowerBlackrockSpire["Gizrul the Slavener"] = {
    overview = "Gizrul the Slavener goes into a |cFF2959D3Frenzy|r and infects players with |cFF2959D3|Hspell:16128|h[Infected Bite]|h|r.",
    roles = {
        tank = { "Use a cooldown when Gizrul enters |cFF2959D3Frenzy|r." },
        healer = { "Cure disease from |cFF2959D3|Hspell:16128|h[Infected Bite]|h|r." },
        dps = { "Burn Gizrul quickly once he enters |cFF2959D3Frenzy|r." },
    },
    overviewTree = {
        { 1, "Gizrul the Slavener", "Use a cooldown when Gizrul enters |cFF2959D3Frenzy|r. Cure disease from |cFF2959D3|Hspell:16128|h[Infected Bite]|h|r. Burn Gizrul quickly once he enters |cFF2959D3Frenzy|r.", 0, 0, nil, nil, nil },
        { 2, "Frenzy", "Gizrul the Slavener goes into a frenzy, increasing his attack speed by 50% for 2 min.", 1, 0, nil, nil, nil },
        { 2, "Fatal Bite", "Gizrul the Slavener bites his current target, inflicting Physical damage and draining health. Gizrul is healed for twice the amount of the health drained.", 1, 0, 20539, "ability_backstab", nil },
        { 2, "Infected Bite", "Gizrul the Slavener bites his current target, inflicting Nature damage every 10 seconds and increasing their Physical damage taken.", 1, 1024, 16128, "spell_shadow_callofbone", nil },
    },
    sections = {
        { 2, "Frenzy", "Gizrul the Slavener goes into a frenzy, increasing his attack speed by 50% for 2 min.", 0, 0, nil, nil, nil },
        { 2, "Fatal Bite", "Gizrul the Slavener bites his current target, inflicting Physical damage and draining health. Gizrul is healed for twice the amount of the health drained.", 0, 0, 20539, "ability_backstab", nil },
        { 2, "Infected Bite", "Gizrul the Slavener bites his current target, inflicting Nature damage every 10 seconds and increasing their Physical damage taken.", 0, 1024, 16128, "spell_shadow_callofbone", nil },
    },
}
J.LowerBlackrockSpire["Overlord Wyrmthalak"] = {
    overview = "Overlord Wyrmthalak calls two of his guards to defend him at 50% health.",
    roles = {
        tank = { "Pick up the guards when they arrive at 50% health." },
        healer = { "Expect heavy damage on the tank once the guards arrive." },
        dps = { "Push Wyrmthalak quickly after 50% health, or kill the guards first." },
    },
    overviewTree = {
        { 1, "Overlord Wyrmthalak", "Pick up the guards when they arrive at 50% health. Expect heavy damage on the tank once the guards arrive. Push Wyrmthalak quickly after 50% health, or kill the guards first.", 0, 0, nil, nil, nil },
        { 2, "Sweeping Slam", "Overlord Wyrmthalak inflicts Physical damage to all players in front of him, knocking them back.", 1, 0, 12887, "ability_devour", nil },
        { 2, "Cleave", "Overlord Wyrmthalak inflicts Physical damage to his current target and their nearest allies, affecting up to 3 targets.", 1, 0, 19983, "ability_warrior_cleave", nil },
        { 2, "Demoralizing Shout", "Overlord Wyrmthalak shouts, reducing melee attack power of all players within 10 yards for 30 sec.", 1, 0, 23511, "ability_warrior_warcry", nil },
        { 0, "The Overlord's Defense", "When Overlord Wyrmthalak reaches 50% remaining health, he calls for two of his guards to defend him in battle.", 1, 0, nil, nil, nil },
        { 1, "Spirestone Warlord", "", 2, 0, nil, nil, 11582 },
        { 2, "Empower Will", "Spirestone Warlords empower their allies, dispelling Polymorph, Charm and Incapacitate from them.", 3, 0, nil, nil, nil },
        { 2, "Frenzy", "Spirestone Wardlord enter a frenzy, increasing their attack speed for 2 min.", 3, 0, nil, nil, nil },
        { 1, "Smolderthorn Berserker", "", 2, 0, nil, nil, 7803 },
        { 2, "Mortal Strike", "Smolderthorn Berserkers mortally wound a player, inflicting Physical damage and reducing the effectiveness of all healing received by 50% for 5 sec.", 3, 0, nil, "ability_warrior_savageblow", nil },
        { 2, "Strike", "Smolderthorn Berserkers strike a player, inflicting Physical damage.", 3, 0, nil, "ability_rogue_ambush", nil },
        { 1, "Bloodaxe Veteran", "", 2, 0, nil, nil, 9633 },
        { 2, "Snap Kick", "Bloodaxe Veterans kick a player, inflicting Physical damage and stunning them for 2 sec.", 3, 0, nil, "ability_kick", nil },
        { 2, "Pummel", "Bloodaxe Veterans pummel a player, inflicting Physical damage and interrupting their spell being cast for 5 sec.", 3, 0, nil, "inv_gauntlets_04", nil },
    },
    stages = {
        { "The Overlord's Defense", "When Overlord Wyrmthalak reaches 50% remaining health, he calls for two of his guards to defend him in battle.", 0 },
    },
    sections = {
        { 2, "Sweeping Slam", "Overlord Wyrmthalak inflicts Physical damage to all players in front of him, knocking them back.", 0, 0, 12887, "ability_devour", nil },
        { 2, "Cleave", "Overlord Wyrmthalak inflicts Physical damage to his current target and their nearest allies, affecting up to 3 targets.", 0, 0, 19983, "ability_warrior_cleave", nil },
        { 2, "Demoralizing Shout", "Overlord Wyrmthalak shouts, reducing melee attack power of all players within 10 yards for 30 sec.", 0, 0, 23511, "ability_warrior_warcry", nil },
        { 0, "The Overlord's Defense", "When Overlord Wyrmthalak reaches 50% remaining health, he calls for two of his guards to defend him in battle.", 0, 0, nil, nil, nil },
        { 1, "Spirestone Warlord", "", 1, 0, nil, nil, 11582 },
        { 2, "Empower Will", "Spirestone Warlords empower their allies, dispelling Polymorph, Charm and Incapacitate from them.", 2, 0, nil, nil, nil },
        { 2, "Frenzy", "Spirestone Wardlord enter a frenzy, increasing their attack speed for 2 min.", 2, 0, nil, nil, nil },
        { 1, "Smolderthorn Berserker", "", 1, 0, nil, nil, 7803 },
        { 2, "Mortal Strike", "Smolderthorn Berserkers mortally wound a player, inflicting Physical damage and reducing the effectiveness of all healing received by 50% for 5 sec.", 2, 0, nil, "ability_warrior_savageblow", nil },
        { 2, "Strike", "Smolderthorn Berserkers strike a player, inflicting Physical damage.", 2, 0, nil, "ability_rogue_ambush", nil },
        { 1, "Bloodaxe Veteran", "", 1, 0, nil, nil, 9633 },
        { 2, "Snap Kick", "Bloodaxe Veterans kick a player, inflicting Physical damage and stunning them for 2 sec.", 2, 0, nil, "ability_kick", nil },
        { 2, "Pummel", "Bloodaxe Veterans pummel a player, inflicting Physical damage and interrupting their spell being cast for 5 sec.", 2, 0, nil, "inv_gauntlets_04", nil },
    },
}
J.LowerBlackrockSpire["Spirestone Butcher (Rare)"] = {
    overview = "The Spirestone Butcher is a rare ogre who fights in melee.",
    roles = {
        tank = { "Face the Butcher away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Butcher." },
    },
    overviewTree = {
        { 1, "Spirestone Butcher (Rare)", "Face the Butcher away from the group. Focus healing on the tank. Attack from behind the Butcher.", 0, 0, nil, nil, nil },
    },
}
J.LowerBlackrockSpire["Spirestone Battle Lord (Rare)"] = {
    overview = "The Spirestone Battle Lord is a rare ogre who fights in melee.",
    roles = {
        tank = { "Face the Battle Lord away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Battle Lord." },
    },
    overviewTree = {
        { 1, "Spirestone Battle Lord (Rare)", "Face the Battle Lord away from the group. Focus healing on the tank. Attack from behind the Battle Lord.", 0, 0, nil, nil, nil },
    },
}
J.LowerBlackrockSpire["Bannok Grimaxe (Rare)"] = {
    overview = "Bannok Grimaxe is a rare ogre who fights in melee.",
    roles = {
        tank = { "Face Bannok away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Bannok." },
    },
    overviewTree = {
        { 1, "Bannok Grimaxe (Rare)", "Face Bannok away from the group. Focus healing on the tank. Attack from behind Bannok.", 0, 0, nil, nil, nil },
    },
}
J.LowerBlackrockSpire["Crystal Fang (Rare)"] = {
    overview = "Crystal Fang is a rare spider who fights in melee.",
    roles = {
        tank = { "Hold Crystal Fang's attention." },
        healer = { "Cure any poisons." },
        dps = { "Attack from behind Crystal Fang." },
    },
    overviewTree = {
        { 1, "Crystal Fang (Rare)", "Hold Crystal Fang's attention. Cure any poisons. Attack from behind Crystal Fang.", 0, 0, nil, nil, nil },
        { 2, "Summon Spire Spiderling", "", 1, 0, 16416, nil, nil },
    },
}

J.UpperBlackrockSpire = J.UpperBlackrockSpire or {}
J.UpperBlackrockSpire["Pyroguard Emberseer"] = {
    overview = "Pyroguard Emberseer is freed when the Blackhand Incarcerators are slain. He blasts nearby players with |cFF2959D3|Hspell:16079|h[Fire Nova]|h|r and |cFF2959D3|Hspell:16536|h[Flame Buffet]|h|r.",
    roles = {
        tank = { "Pick up Emberseer as soon as he breaks free." },
        healer = { "Heal everyone hit by |cFF2959D3|Hspell:16079|h[Fire Nova]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:16079|h[Fire Nova]|h|r range." },
    },
    overviewTree = {
        { 1, "Pyroguard Emberseer", "Pick up Emberseer as soon as he breaks free. Heal everyone hit by |cFF2959D3|Hspell:16079|h[Fire Nova]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:16079|h[Fire Nova]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Fire Nova", "Pyroguard Emberseer inflicts Fire damage to nearby players.", 1, 0, 16079, "spell_fire_sealoffire", nil },
        { 2, "Flame Buffet", "Pyroguard Emberseer inflicts 30 Fire damage to a player and increases the Fire damage it takes by 30 for 45 sec.", 1, 0, 16536, "spell_fire_fireball", nil },
    },
}
J.UpperBlackrockSpire["Solakar Flamewreath"] = {
    overview = "Solakar Flamewreath comes after waves of Rookery Guardians and Hatchers. He uses |cFF2959D3|Hspell:16727|h[War Stomp]|h|r.",
    roles = {
        tank = { "Pick up the Rookery Hatchers and Guardians in each wave." },
        healer = { "Heal through |cFF2959D3|Hspell:16727|h[War Stomp]|h|r on melee players." },
        dps = { "Kill the Rookery Hatchers before they hatch more whelps." },
    },
    overviewTree = {
        { 1, "Solakar Flamewreath", "Pick up the Rookery Hatchers and Guardians in each wave. Heal through |cFF2959D3|Hspell:16727|h[War Stomp]|h|r on melee players. Kill the Rookery Hatchers before they hatch more whelps.", 0, 0, nil, nil, nil },
        { 2, "War Stomp", "Solakar Flamewreath inflicts normal damage plus 50 to nearby players, knocking them back and stunning them for 5 sec.", 1, 0, 16727, "ability_bullrush", nil },
    },
}
J.UpperBlackrockSpire["Goraluk Anvilcrack"] = {
    overview = "Goraluk Anvilcrack strikes with |cFF2959D3|Hspell:25710|h[Heroic Strike]|h|r and |cFF2959D3|Hspell:3148|h[Head Crack]|h|r.",
    roles = {
        tank = { "Use cooldowns as needed." },
        healer = { "Keep the tank topped up." },
        dps = { "Attack from behind Goraluk." },
    },
    overviewTree = {
        { 1, "Goraluk Anvilcrack", "Use cooldowns as needed. Keep the tank topped up. Attack from behind Goraluk.", 0, 0, nil, nil, nil },
        { 2, "Backhand", "Backhands a player, stunning them for 2 sec.", 1, 0, 6253, "inv_gauntlets_05", nil },
        { 2, "Head Crack", "Goraluk Anvilcrack reduces a player's Stamina by 1 for 20 sec.", 1, 0, 3148, "ability_thunderbolt", nil },
        { 2, "Heroic Strike", "A strong attack that increases melee damage by 11 and causes a high amount of threat.", 1, 0, 25710, "ability_rogue_ambush", nil },
    },
}
J.UpperBlackrockSpire["Warchief Rend Blackhand"] = {
    overview = "Rend Blackhand watches from above as waves of orcs and dragonkin attack. Once they fall, Rend and his dragon Gyth enter the arena.",
    roles = {
        tank = { "Pick up Gyth first; Rend joins the fight once Gyth is badly hurt." },
        healer = { "Dispel |cFF2959D3|Hspell:18798|h[Freeze]|h|r and heal through Gyth's breath attacks." },
        dps = { "Kill Gyth first, then Rend.", "Stay out of |cFF2959D3|Hspell:13736|h[Whirlwind]|h|r." },
    },
    overviewTree = {
        { 0, "Stage One: Gyth", "Warchief Rend Blackhand rides his drake Gyth into the Blackrock Stadium once the waves of Dark Horde defenders have fallen.", 0, 0, nil, nil, nil },
        { 1, "Gyth", "Rend rides Gyth into the Blackrock Stadium after the waves of Dark Horde fall. Gyth breathes fire, frost and acid. Face him away from the group.", 1, 0, nil, nil, 9806 },
        { 2, "Freeze", "", 2, 0, 18798, "spell_frost_glacier", nil },
        { 2, "Corrosive Acid Breath", "Gyth shoots a cloud of acidic breath at players in a cone in front of him, reducing their armor and inflicting Nature damage every 5 sec. for 30 sec.", 2, 0, 20667, "spell_nature_acid_01", nil },
        { 2, "Flame Breath", "Gyth inflicts 10 Fire damage to players in a cone in front of him.", 2, 0, 9573, "spell_fire_fire", nil },
        { 0, "Stage Two: The False Warchief", "When Gyth reaches 25% remaining health, Warchief Rend Blackhand dismounts and joins the fight.", 0, 0, nil, nil, nil },
        { 1, "Warchief Rend Blackhand", "When Gyth reaches 25% health, Rend dismounts and joins the fight. Melee should move out of his Whirlwind.", 1, 0, nil, nil, 9778 },
        { 2, "Whirlwind", "Warchief Rend Blackhand attacks nearby players in a whirlwind of steel that lasts 2 sec. and inflicts normal damage plus 300.", 2, 0, 13736, "ability_whirlwind", nil },
        { 2, "Thunderclap", "Warchief Rend Blackhand inflicts 71 to 79 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec.", 2, 0, 15588, "spell_nature_thunderclap", nil },
        { 2, "Cleave", "Warchief Rend Blackhand makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player.", 2, 0, 20569, "ability_warrior_cleave", nil },
    },
}
J.UpperBlackrockSpire["The Beast"] = {
    overview = "The Beast charges players with |cFF2959D3|Hspell:16636|h[Berserker Charge]|h|r, fears them with |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r and knocks them away with |cFF2959D3|Hspell:16785|h[Flamebreak]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall and taunt The Beast back after |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:16785|h[Flamebreak]|h|r and |cFF2959D3|Hspell:15570|h[Immolate]|h|r." },
        dps = { "Ranged attackers stay spread out to limit |cFF2959D3|Hspell:16636|h[Berserker Charge]|h|r." },
    },
    overviewTree = {
        { 1, "The Beast", "Fight with your back to a wall and taunt The Beast back after |cFF2959D3|Hspell:14100|h[Terrifying Roar]|h|r. Heal through |cFF2959D3|Hspell:16785|h[Flamebreak]|h|r and |cFF2959D3|Hspell:15570|h[Immolate]|h|r. Ranged attackers stay spread out to limit |cFF2959D3|Hspell:16636|h[Berserker Charge]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Flamebreak", "The Beast inflicts Fire damage to nearby players, knocking them back.", 1, 0, 16785, "spell_holy_excorcism_02", nil },
        { 2, "Berserker Charge", "The Beast charges at a player, knocking them back and inflicting normal damage plus 300.", 1, 0, 16636, "ability_warrior_charge", nil },
        { 2, "Terrifying Roar", "The Beast causes nearby players to flee in fear for 5 sec.", 1, 0, 14100, "ability_devour", nil },
        { 2, "Immolate", "The Beast burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec.", 1, 0, 15570, "spell_fire_immolation", nil },
        { 2, "Fire Blast", "The Beast inflicts Fire damage to a player.", 1, 0, 16144, "spell_fire_fireball", nil },
        { 2, "Fireball", "The Beast inflicts Fire damage to a player.", 1, 0, 16788, "spell_fire_flamebolt", nil },
    },
}
J.UpperBlackrockSpire["General Drakkisath"] = {
    overview = "General Drakkisath breathes fire, |cFF2959D3|Hspell:20569|h[Cleave]|h|rs and spreads |cFF2959D3|Hspell:16805|h[Conflagration]|h|r, guarded by two Chromatic Elite Guards.",
    roles = {
        tank = { "Pick up Drakkisath and his guards, and face them away from the group." },
        healer = { "Heal through |cFF2959D3|Hspell:16805|h[Conflagration]|h|r and |cFF2959D3|Hspell:9573|h[Flame Breath]|h|r." },
        dps = { "Kill the guards first, then Drakkisath." },
    },
    overviewTree = {
        { 1, "General Drakkisath", "Pick up Drakkisath and his guards, and face them away from the group. Heal through |cFF2959D3|Hspell:16805|h[Conflagration]|h|r and |cFF2959D3|Hspell:9573|h[Flame Breath]|h|r. Kill the guards first, then Drakkisath.", 0, 0, nil, nil, nil },
        { 2, "Conflagration", "Sets a player aflame, inflicting 3000 Fire damage over 10 sec. and sending them into a state of panic. While the target is affected, the flames periodically scorch its nearby allies for 300 damage as well.", 1, 0, 16805, "spell_fire_incinerate", nil },
        { 2, "Cleave", "General Drakkisath makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player.", 1, 0, 20569, "ability_warrior_cleave", nil },
        { 2, "Flame Breath", "General Drakkisath inflicts 10 Fire damage to players in a cone in front of him.", 1, 0, 9573, "spell_fire_fire", nil },
        { 2, "Thunderclap", "General Drakkisath inflicts 24 to 26 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec.", 1, 0, 8078, "spell_nature_thunderclap", nil },
    },
}
J.UpperBlackrockSpire["Jed Runewatcher (Rare)"] = {
    overview = "Jed Runewatcher charges with |cFF2959D3|Hspell:15749|h[Shield Charge]|h|r and interrupts with |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r.",
    roles = {
        tank = { "Hold Jed's attention." },
        healer = { "Avoid Jed's melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals." },
        dps = { "Attack from behind Jed." },
    },
    overviewTree = {
        { 1, "Jed Runewatcher (Rare)", "Hold Jed's attention. Avoid Jed's melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals. Attack from behind Jed.", 0, 0, nil, nil, nil },
        { 2, "Shield Charge", "Jed Runewatcher charges a player, knocking them back and inflicting normal damage plus 150.", 1, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Shield Bash", "Jed Runewatcher bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec.", 1, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Strike", "Jed Runewatcher strikes at a player, inflicting increased melee damage.", 1, 0, 14516, "ability_rogue_ambush", nil },
    },
}

J.DireMaulEast = J.DireMaulEast or {}
J.DireMaulEast["Pusillin"] = {
    overview = "Pusillin leads players on a chase through Warpwood Quarter before fighting with |cFF2959D3|Hspell:17145|h[Blast Wave]|h|r, |cFF2959D3|Hspell:14145|h[Fire Blast]|h|r and |cFF2959D3|Hspell:15242|h[Fireball]|h|r.",
    roles = {
        tank = { "Pick up Pusillin's imp friends when the fight begins." },
        healer = { "Heal through |cFF2959D3|Hspell:17145|h[Blast Wave]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:15242|h[Fireball]|h|r." },
    },
    overviewTree = {
        { 1, "Pusillin", "Pick up Pusillin's imp friends when the fight begins. Heal through |cFF2959D3|Hspell:17145|h[Blast Wave]|h|r. Interrupt |cFF2959D3|Hspell:15242|h[Fireball]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Spirit of Runn Tum", "", 1, 0, 22735, "inv_misc_food_55", nil },
        { 2, "Blast Wave", "Pusillin unleashes a wave of flame, inflicting Fire damage to nearby players and reducing their movement speed for 6 sec.", 1, 0, 17145, "spell_holy_excorcism_02", nil },
        { 2, "Fire Blast", "Pusillin inflicts Fire damage to a player.", 1, 0, 14145, "spell_fire_fireball", nil },
        { 2, "Fireball", "Pusillin inflicts Fire damage to a player.", 1, 0, 15242, "spell_fire_flamebolt", nil },
    },
}
J.DireMaulEast["Zevrim Thornhoof"] = {
    overview = "Zevrim Thornhoof |cFF2959D3|Hspell:22651|h[Sacrifice]|h|rs players, holding them helpless, and causes |cFF2959D3|Hspell:22478|h[Intense Pain]|h|r.",
    roles = {
        tank = { "Hold Zevrim's attention." },
        healer = { "Heal the target of |cFF2959D3|Hspell:22651|h[Sacrifice]|h|r immediately." },
        dps = { "Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Zevrim Thornhoof", "Hold Zevrim's attention. Heal the target of |cFF2959D3|Hspell:22651|h[Sacrifice]|h|r immediately. Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Intense Pain", "Zevrim Thornhoof inflicts 200 Shadow damage to all players within 20 yards every 3 seconds for 15 sec. This effect stacks.", 1, 164, 22478, "spell_shadow_shadowwordpain", nil },
        { 2, "Sacrifice", "Zevrim Thornhoof teleports a player to his sacrificial altar. Sacrifice stuns the sacrificed player and drains 300 health every 1 sec for 8 sec.", 1, 52, 22651, "spell_shadow_antimagicshell", nil },
        { 2, "Shadow Bolt Volley", "Zevrim Thornhoof hurls missiles of dark magic, inflicting 877 Shadow damage to nearby enemies within 30 yards.", 1, 64, nil, "spell_shadow_shadowbolt", nil },
    },
    sections = {
        { 2, "Intense Pain", "Zevrim Thornhoof inflicts 200 Shadow damage to all players within 20 yards every 3 seconds for 15 sec. This effect stacks.", 0, 164, 22478, "spell_shadow_shadowwordpain", nil },
        { 2, "Sacrifice", "Zevrim Thornhoof teleports a player to his sacrificial altar. Sacrifice stuns the sacrificed player and drains 300 health every 1 sec for 8 sec.", 0, 52, 22651, "spell_shadow_antimagicshell", nil },
        { 2, "Shadow Bolt Volley", "Zevrim Thornhoof hurls missiles of dark magic, inflicting 877 Shadow damage to nearby enemies within 30 yards.", 0, 64, nil, "spell_shadow_shadowbolt", nil },
    },
}
J.DireMaulEast["Hydrospawn"] = {
    overview = "Hydrospawn |cFF2959D3|Hspell:22420|h[Submersion]|h|rs, summons Hydrolings and erupts with |cFF2959D3|Hspell:22421|h[Massive Geyser]|h|r.",
    roles = {
        tank = { "Pick up the Hydrolings." },
        healer = { "Heal players thrown by |cFF2959D3|Hspell:22421|h[Massive Geyser]|h|r." },
        dps = { "Kill the Hydrolings quickly." },
    },
    overviewTree = {
        { 1, "Hydrospawn", "Pick up the Hydrolings. Heal players thrown by |cFF2959D3|Hspell:22421|h[Massive Geyser]|h|r. Kill the Hydrolings quickly.", 0, 0, nil, nil, nil },
        { 2, "Submersion", "Hydrospawn reduces the Stamina of all players within 0 yards by 10% for 1 min.  This effect stacks.", 1, 160, 22420, "spell_shadow_demonbreath", nil },
        { 2, "Riptide", "Hydrospawn inflicts 100 Frost damage to all players within 0 yards and knocks them back. Players affected by Riptide are disarmed for 4 sec.", 1, 0, 22419, "ability_warrior_disarm", nil },
        { 2, "Massive Geyser", "Hydrospawn summons a Massive Geyser that inflicts 500 Frost damage to all players within 10 yards and knocks them back.", 1, 32, 22421, "spell_frost_summonwaterelemental", nil },
        { 1, "Hydroling", "Hydrospawn summons 2 Hydrolings at 66% and 33% health remaining.", 1, 35, nil, nil, 5561 },
        { 2, "Hydrojet", "The Hydroling has a chance to knock a player back and reduce their threat to zero whenever they strike a player in melee combat.", 2, 1, 22715, "spell_frost_chillingblast", nil },
    },
    sections = {
        { 2, "Submersion", "Hydrospawn reduces the Stamina of all players within 0 yards by 10% for 1 min.  This effect stacks.", 0, 160, 22420, "spell_shadow_demonbreath", nil },
        { 2, "Riptide", "Hydrospawn inflicts 100 Frost damage to all players within 0 yards and knocks them back. Players affected by Riptide are disarmed for 4 sec.", 0, 0, 22419, "ability_warrior_disarm", nil },
        { 2, "Massive Geyser", "Hydrospawn summons a Massive Geyser that inflicts 500 Frost damage to all players within 10 yards and knocks them back.", 0, 32, 22421, "spell_frost_summonwaterelemental", nil },
        { 1, "Hydroling", "Hydrospawn summons 2 Hydrolings at 66% and 33% health remaining.", 0, 35, nil, nil, 5561 },
        { 2, "Hydrojet", "The Hydroling has a chance to knock a player back and reduce their threat to zero whenever they strike a player in melee combat.", 1, 1, 22715, "spell_frost_chillingblast", nil },
    },
}
J.DireMaulEast["Lethtendris"] = {
    overview = "Lethtendris casts |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r and |cFF2959D3|Hspell:14887|h[Shadow Bolt Volley]|h|r and is joined by her imp, Pimgib.",
    roles = {
        tank = { "Pick up Lethtendris and Pimgib." },
        healer = { "Remove |cFF2959D3|Hspell:16247|h[Curse of Thorns]|h|r and |cFF2959D3|Hspell:13338|h[Curse of Tongues]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r; it is deadly." },
    },
    overviewTree = {
        { 1, "Lethtendris", "Pick up Lethtendris and Pimgib. Remove |cFF2959D3|Hspell:16247|h[Curse of Thorns]|h|r and |cFF2959D3|Hspell:13338|h[Curse of Tongues]|h|r. Interrupt |cFF2959D3|Hspell:22709|h[Void Bolt]|h|r; it is deadly.", 0, 0, nil, nil, nil },
        { 1, "Lethtendris", "", 1, 0, nil, nil, 21012 },
        { 2, "Void Bolt", "Lethtendris inflicts 1000 Shadow damage to her target.", 2, 112, 22709, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bolt Volley", "Lethtendris inflicts 877 Shadow damage to all players within 30 yards.", 2, 68, 14887, "spell_shadow_shadowbolt", nil },
        { 2, "Curse of Thorns", "Lethtendris curses a player with Curse of Thorns. Curse of Thorns has a 50% chance on every melee attack made by the cursed player to inflict 60 Shadow damage to the cursed player.  Curse of Thorns lasts 3 min.", 2, 260, 16247, "spell_shadow_antishadow", nil },
        { 2, "Curse of Tongues", "Lethtendris curses a player to speak in Demonic for 15 sec.  Curse of Tongues reduces casting speed by 50%.", 2, 256, 13338, "spell_shadow_curseoftounges", nil },
        { 2, "Immolate", "Lethtendris inflicts 81.9 Fire damage to her current target. Immolate continues to inflict 280.7 Fire damage to the enemy every 0 sec for 21 sec.", 2, 192, 20787, "spell_fire_immolation", nil },
        { 2, "Enlarge", "Lethtendris enlarges Pimgib for 30 sec.  While enlarged, Pimgib inflicts 6% more damage and casts spells 100% faster.", 2, 160, 22710, "spell_nature_strength", nil },
        { 1, "Pimgib", "", 1, 3, nil, nil, 65891 },
        { 2, "Blast Wave", "Pimgib inflicts 766 Fire damage to all players within 10 yards and reduces their movement speed by 50% for 6 sec.", 2, 64, nil, "spell_holy_excorcism_02", nil },
        { 2, "Fireball", "Pimgib inflicts Fire damage to a player.", 2, 64, nil, "spell_fire_flamebolt", nil },
        { 2, "Flame Buffet", "Pimgib inflicts 20 Fire damage to a player and increases the Fire damage that player takes from all sources by 20% for 20 sec. This effect stacks.", 2, 128, nil, "spell_fire_fireball", nil },
    },
    sections = {
        { 1, "Lethtendris", "", 0, 0, nil, nil, 21012 },
        { 2, "Void Bolt", "Lethtendris inflicts 1000 Shadow damage to her target.", 1, 112, 22709, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bolt Volley", "Lethtendris inflicts 877 Shadow damage to all players within 30 yards.", 1, 68, 14887, "spell_shadow_shadowbolt", nil },
        { 2, "Curse of Thorns", "Lethtendris curses a player with Curse of Thorns. Curse of Thorns has a 50% chance on every melee attack made by the cursed player to inflict 60 Shadow damage to the cursed player.  Curse of Thorns lasts 3 min.", 1, 260, 16247, "spell_shadow_antishadow", nil },
        { 2, "Curse of Tongues", "Lethtendris curses a player to speak in Demonic for 15 sec.  Curse of Tongues reduces casting speed by 50%.", 1, 256, 13338, "spell_shadow_curseoftounges", nil },
        { 2, "Immolate", "Lethtendris inflicts 81.9 Fire damage to her current target. Immolate continues to inflict 280.7 Fire damage to the enemy every 0 sec for 21 sec.", 1, 192, 20787, "spell_fire_immolation", nil },
        { 2, "Enlarge", "Lethtendris enlarges Pimgib for 30 sec.  While enlarged, Pimgib inflicts 6% more damage and casts spells 100% faster.", 1, 160, 22710, "spell_nature_strength", nil },
        { 1, "Pimgib", "", 0, 3, nil, nil, 65891 },
        { 2, "Blast Wave", "Pimgib inflicts 766 Fire damage to all players within 10 yards and reduces their movement speed by 50% for 6 sec.", 1, 64, nil, "spell_holy_excorcism_02", nil },
        { 2, "Fireball", "Pimgib inflicts Fire damage to a player.", 1, 64, nil, "spell_fire_flamebolt", nil },
        { 2, "Flame Buffet", "Pimgib inflicts 20 Fire damage to a player and increases the Fire damage that player takes from all sources by 20% for 20 sec. This effect stacks.", 1, 128, nil, "spell_fire_fireball", nil },
    },
}
J.DireMaulEast["Alzzin the Wildshaper"] = {
    overview = "Alzzin the Wildshaper shifts between Satyr, tree and wolf forms, and calls imp minions at 50% health.",
    roles = {
        tank = { "Pick up Alzzin's minions at 50% health." },
        healer = { "Cure |cFF2959D3|Hspell:22661|h[Enervate]|h|r and |cFF2959D3|Hspell:22662|h[Wither]|h|r." },
        dps = { "Kill the minions and interrupt |cFF2959D3Wild Regneration|r." },
    },
    overviewTree = {
        { 1, "Alzzin the Wildshaper", "Pick up Alzzin's minions at 50% health. Cure |cFF2959D3|Hspell:22661|h[Enervate]|h|r and |cFF2959D3|Hspell:22662|h[Wither]|h|r. Kill the minions and interrupt |cFF2959D3Wild Regneration|r.", 0, 0, nil, nil, nil },
        { 0, "Satyr Form", "Alzzin the Wildshaper uses these abilities in Satyr form.", 1, 0, nil, nil, nil },
        { 2, "Enervate", "Alzzin the Wildshaper saps a player, draining 200 mana every 1 sec for 10 sec.", 2, 608, 22661, "ability_creature_poison_03", nil },
        { 2, "Wither", "Alzzin the Wildshaper inflicts 800 Nature damage to a player and leaves a withering disease, inflicting an additional 150 Nature damage every 3 sec and reduces their Strength, Intellect, or Agility by 100% for 21 sec.", 2, 1092, 22662, "spell_nature_nullifydisease", nil },
        { 2, "Thorns", "Alzzin the Wildshaper covers himself in Thorns, inflicting 1 Nature damage to all players that attack Alzzin the Wildshaper for until cancelled.", 2, 0, 22128, "spell_nature_thorns", nil },
        { 2, "Tree Form", "Alzzin the Wildshaper transforms into a Tree, increasing his armor by 3000% and increasing his melee damage by 25% for 30 sec. Alzzin the Wildshaper uses these abilities in Tree form.", 1, 0, nil, nil, nil },
        { 2, "Wild Regneration", "Alzzin the Wildshaper heals 50% health every 2 sec for 20 sec.", 2, 192, nil, nil, nil },
        { 2, "Knock Away", "Alzzin the Wildshaper inflicts 30 Physical damage to a player and knocks them back. Knock Away reduces the threat of the affected player to zero.", 2, 1, 10101, "inv_gauntlets_05", nil },
        { 2, "Disarm", "Alzzin the Wildshaper disarms a player for 6 sec.", 2, 0, 22691, "ability_warrior_disarm", nil },
        { 2, "Entangling Roots", "Alzzin the Wildshaper entangles a player in roots for 10 sec, immobilizing them and inflicting 233.9 Nature damage every 3 sec.", 2, 192, nil, "spell_nature_stranglevines", nil },
        { 2, "Dire Wolf Form", "Alzzin the Wildshaper transforms into a Dire Wolf, increasing attack speed by 75% and melee damage by 50% for 30 sec.  Alzzin the Wildshaper uses these abilities in Dire Wolf form.", 1, 5, nil, nil, nil },
        { 2, "Mangle", "Alzzin the Wildshaper mangles a player, slowing movement speed by 50% and inflicting 200 Physical damage every 2 seconds for 20 sec.", 2, 4, 22689, "ability_druid_disembowel", nil },
        { 2, "Thrash", "Alzzin the Wildshaper gains extra attacks in Wolf Form.", 2, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Vicious Bite", "Alzzin the Wildshaper inflicts 0 Physical damage to up to 2 players in front of him.", 2, 4, 19319, "ability_racial_cannibalize", nil },
        { 0, "Come Minions!", "Alzzin the Whildshaper calls several Imp minions to come to his aid at 50% health remaining.", 1, 35, nil, nil, nil },
        { 1, "Alzzin's Minion", "Alzzin's Minions will set the threat of their current target to zero whenever they successfully land a damaging melee attack.", 2, 3, nil, nil, 911 },
    },
    stages = {
        { "Satyr Form", "Alzzin the Wildshaper uses these abilities in Satyr form.", 0 },
        { "Come Minions!", "Alzzin the Whildshaper calls several Imp minions to come to his aid at 50% health remaining.", 0 },
    },
    sections = {
        { 0, "Satyr Form", "Alzzin the Wildshaper uses these abilities in Satyr form.", 0, 0, nil, nil, nil },
        { 2, "Enervate", "Alzzin the Wildshaper saps a player, draining 200 mana every 1 sec for 10 sec.", 1, 608, 22661, "ability_creature_poison_03", nil },
        { 2, "Wither", "Alzzin the Wildshaper inflicts 800 Nature damage to a player and leaves a withering disease, inflicting an additional 150 Nature damage every 3 sec and reduces their Strength, Intellect, or Agility by 100% for 21 sec.", 1, 1092, 22662, "spell_nature_nullifydisease", nil },
        { 2, "Thorns", "Alzzin the Wildshaper covers himself in Thorns, inflicting 1 Nature damage to all players that attack Alzzin the Wildshaper for until cancelled.", 1, 0, 22128, "spell_nature_thorns", nil },
        { 2, "Tree Form", "Alzzin the Wildshaper transforms into a Tree, increasing his armor by 3000% and increasing his melee damage by 25% for 30 sec. Alzzin the Wildshaper uses these abilities in Tree form.", 0, 0, nil, nil, nil },
        { 2, "Wild Regneration", "Alzzin the Wildshaper heals 50% health every 2 sec for 20 sec.", 1, 192, nil, nil, nil },
        { 2, "Knock Away", "Alzzin the Wildshaper inflicts 30 Physical damage to a player and knocks them back. Knock Away reduces the threat of the affected player to zero.", 1, 1, 10101, "inv_gauntlets_05", nil },
        { 2, "Disarm", "Alzzin the Wildshaper disarms a player for 6 sec.", 1, 0, 22691, "ability_warrior_disarm", nil },
        { 2, "Entangling Roots", "Alzzin the Wildshaper entangles a player in roots for 10 sec, immobilizing them and inflicting 233.9 Nature damage every 3 sec.", 1, 192, nil, "spell_nature_stranglevines", nil },
        { 2, "Dire Wolf Form", "Alzzin the Wildshaper transforms into a Dire Wolf, increasing attack speed by 75% and melee damage by 50% for 30 sec.  Alzzin the Wildshaper uses these abilities in Dire Wolf form.", 0, 5, nil, nil, nil },
        { 2, "Mangle", "Alzzin the Wildshaper mangles a player, slowing movement speed by 50% and inflicting 200 Physical damage every 2 seconds for 20 sec.", 1, 4, 22689, "ability_druid_disembowel", nil },
        { 2, "Thrash", "Alzzin the Wildshaper gains extra attacks in Wolf Form.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Vicious Bite", "Alzzin the Wildshaper inflicts 0 Physical damage to up to 2 players in front of him.", 1, 4, 19319, "ability_racial_cannibalize", nil },
        { 0, "Come Minions!", "Alzzin the Whildshaper calls several Imp minions to come to his aid at 50% health remaining.", 0, 35, nil, nil, nil },
        { 1, "Alzzin's Minion", "Alzzin's Minions will set the threat of their current target to zero whenever they successfully land a damaging melee attack.", 1, 3, nil, nil, 911 },
    },
}
J.DireMaulEast["Isalien"] = {
    overview = "Isalien is a summoned night elf priestess who calls her pet and uses |cFF2959D3|Hspell:27636|h[Starshards]|h|r and |cFF2959D3|Hspell:14443|h[Multi-Shot]|h|r.",
    roles = {
        tank = { "Pick up Isalien's pet." },
        healer = { "Heal through |cFF2959D3|Hspell:27636|h[Starshards]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:27637|h[Regrowth]|h|r." },
    },
    overviewTree = {
        { 1, "Isalien", "Pick up Isalien's pet. Heal through |cFF2959D3|Hspell:27636|h[Starshards]|h|r. Interrupt |cFF2959D3|Hspell:27637|h[Regrowth]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Call Pet", "", 1, 0, 27639, "temp", nil },
        { 2, "Multi-Shot", "Isalien fires a volley of missiles at a player and its nearby allies, striking up to 3 targets for normal damage plus 50.", 1, 0, 14443, "ability_upgrademoonglaive", nil },
        { 2, "Net", "Isalien immobilizes a player for 5 sec.", 1, 0, 12024, "ability_ensnare", nil },
        { 2, "Regrowth", "Isalien heals an ally for a fixed amount, then heals additional damage every 3 sec. for 21 sec.", 1, 0, 27637, "spell_nature_resistnature", nil },
        { 2, "Starshards", "Rains starshards down on the player target's head, causing 3000 Arcane damage over 6 sec.", 1, 0, 27636, "spell_arcane_starfire", nil },
        { 2, "Vengeance", "", 1, 0, 25164, "spell_shadow_unholyfrenzy", nil },
    },
}

J.DireMaulWest = J.DireMaulWest or {}
J.DireMaulWest["Tendris Warpwood"] = {
    overview = "Tendris Warpwood calls Ironbark Protectors to his aid when the fight begins.",
    roles = {
        tank = { "Pick up the Ironbark Protectors along with Tendris." },
        healer = { "Heal players rooted by |cFF2959D3|Hspell:22994|h[Entangle]|h|r and |cFF2959D3|Hspell:22924|h[Grasping Vines]|h|r." },
        dps = { "Kill the Ironbark Protectors first." },
    },
    overviewTree = {
        { 1, "Tendris Warpwood", "Pick up the Ironbark Protectors along with Tendris. Heal players rooted by |cFF2959D3|Hspell:22994|h[Entangle]|h|r and |cFF2959D3|Hspell:22924|h[Grasping Vines]|h|r. Kill the Ironbark Protectors first.", 0, 0, nil, nil, nil },
        { 0, "Intruder Alert!", "Tendris Warpwood calls any living Ironbark Protectors to come to his aid when players begin the fight.", 1, 48, nil, nil, nil },
        { 1, "Ironbark Protector", "", 2, 0, nil, nil, 13489 },
        { 2, "Trample", "The Ironbark Protector inflicts 8 Physical damage to all players within 10 yards.", 3, 4, 5568, "spell_nature_natureswrath", nil },
        { 2, "Knock Away", "The Ironbark Protector inflicts 30 Physical damage to a player and knocks them away, reducing the threat of the player by 50%.", 3, 1, nil, "inv_gauntlets_05", nil },
        { 2, "Entangling Roots", "The Ironbark Protector entangles up to 2 players in roots, inflicting 233.9 Nature damage every 3 sec and immobilizing them for 10 sec.", 3, 32, nil, "spell_nature_stranglevines", nil },
        { 2, "Trample", "Tendris Warpwood inflicts 8 Physical damage to all players within 10 yards.", 1, 4, 5568, "spell_nature_natureswrath", nil },
        { 2, "Grasping Vines", "Tendris Warpwood inflicts 600 Physical damage to all players within 10 yards, knocking them down and immobilizing them for 10 sec.", 1, 192, 22924, "spell_nature_earthquake", nil },
        { 2, "Entangle", "Tendris Warpwood teleports a player to him and entangles them in roots, inflicting 146.2 Nature damage every 3 sec and immobilizing them for 10 sec.", 1, 160, 22994, "spell_nature_stranglevines", nil },
    },
    stages = {
        { "Intruder Alert!", "Tendris Warpwood calls any living Ironbark Protectors to come to his aid when players begin the fight.", 0 },
    },
    sections = {
        { 0, "Intruder Alert!", "Tendris Warpwood calls any living Ironbark Protectors to come to his aid when players begin the fight.", 0, 48, nil, nil, nil },
        { 1, "Ironbark Protector", "", 1, 0, nil, nil, 13489 },
        { 2, "Trample", "The Ironbark Protector inflicts 8 Physical damage to all players within 10 yards.", 2, 4, 5568, "spell_nature_natureswrath", nil },
        { 2, "Knock Away", "The Ironbark Protector inflicts 30 Physical damage to a player and knocks them away, reducing the threat of the player by 50%.", 2, 1, nil, "inv_gauntlets_05", nil },
        { 2, "Entangling Roots", "The Ironbark Protector entangles up to 2 players in roots, inflicting 233.9 Nature damage every 3 sec and immobilizing them for 10 sec.", 2, 32, nil, "spell_nature_stranglevines", nil },
        { 2, "Trample", "Tendris Warpwood inflicts 8 Physical damage to all players within 10 yards.", 0, 4, 5568, "spell_nature_natureswrath", nil },
        { 2, "Grasping Vines", "Tendris Warpwood inflicts 600 Physical damage to all players within 10 yards, knocking them down and immobilizing them for 10 sec.", 0, 192, 22924, "spell_nature_earthquake", nil },
        { 2, "Entangle", "Tendris Warpwood teleports a player to him and entangles them in roots, inflicting 146.2 Nature damage every 3 sec and immobilizing them for 10 sec.", 0, 160, 22994, "spell_nature_stranglevines", nil },
    },
}
J.DireMaulWest["Illyanna Ravenoak"] = {
    overview = "Illyanna Ravenoak fights alongside her bear, Ferra, using |cFF2959D3|Hspell:22908|h[Volley]|h|r and |cFF2959D3|Hspell:22910|h[Immolation Trap]|h|r.",
    roles = {
        tank = { "Pick up Ferra." },
        healer = { "Heal through |cFF2959D3|Hspell:22908|h[Volley]|h|r and |cFF2959D3|Hspell:14443|h[Multi-Shot]|h|r." },
        dps = { "Kill Ferra first, then Illyanna." },
    },
    overviewTree = {
        { 1, "Illyanna Ravenoak", "Pick up Ferra. Heal through |cFF2959D3|Hspell:22908|h[Volley]|h|r and |cFF2959D3|Hspell:14443|h[Multi-Shot]|h|r. Kill Ferra first, then Illyanna.", 0, 0, nil, nil, nil },
        { 1, "Ferra", "Ferra is Illyanna Ravenoak's faithful companion and will fight by her side to the death.", 1, 1, nil, nil, 1083 },
        { 2, "Charge", "Ferra charges a player, inflicting 75 Physical damage and stunning them for 2 sec.", 2, 0, nil, nil, nil },
        { 2, "Maul", "Ferra inflicts 10 Physical damage to a player.", 2, 4, nil, nil, nil },
        { 2, "Multi-Shot", "Illyanna Ravenoak inflicts 225 Physical damage to up 10 players in front of her.", 1, 4, nil, "ability_upgrademoonglaive", nil },
        { 2, "Volley", "Illyanna Ravenoak shoots a raining volley of arrows to all players within an area 8 yards wide. Volley inflicts 5 Arcane damage every 1 sec for 6 sec.", 1, 4, 22908, "ability_marksmanship", nil },
        { 2, "Immolation Trap", "Illyanna Ravenoak throws an Immolation Trap nearby. The Immolation Trap lasts 1 min or until a player walks over it.\n\nThe Immolation Trap inflicts 1.2 Fire damage every 3 sec for 15 sec to the player who triggers the trap.", 1, 160, 22910, "spell_fire_flameshock", nil },
        { 2, "Concussive Shot", "Illyanna Ravenoak dazes a player, reducing their movement speed by 50% for 3 sec.  Concussive Shot has a 50% chance to stun the player for 3 sec instead.", 1, 128, 22914, "spell_frost_stun", nil },
    },
    sections = {
        { 1, "Ferra", "Ferra is Illyanna Ravenoak's faithful companion and will fight by her side to the death.", 0, 1, nil, nil, 1083 },
        { 2, "Charge", "Ferra charges a player, inflicting 75 Physical damage and stunning them for 2 sec.", 1, 0, nil, nil, nil },
        { 2, "Maul", "Ferra inflicts 10 Physical damage to a player.", 1, 4, nil, nil, nil },
        { 2, "Multi-Shot", "Illyanna Ravenoak inflicts 225 Physical damage to up 10 players in front of her.", 0, 4, nil, "ability_upgrademoonglaive", nil },
        { 2, "Volley", "Illyanna Ravenoak shoots a raining volley of arrows to all players within an area 8 yards wide. Volley inflicts 5 Arcane damage every 1 sec for 6 sec.", 0, 4, 22908, "ability_marksmanship", nil },
        { 2, "Immolation Trap", "Illyanna Ravenoak throws an Immolation Trap nearby. The Immolation Trap lasts 1 min or until a player walks over it.\n\nThe Immolation Trap inflicts 1.2 Fire damage every 3 sec for 15 sec to the player who triggers the trap.", 0, 160, 22910, "spell_fire_flameshock", nil },
        { 2, "Concussive Shot", "Illyanna Ravenoak dazes a player, reducing their movement speed by 50% for 3 sec.  Concussive Shot has a 50% chance to stun the player for 3 sec instead.", 0, 128, 22914, "spell_frost_stun", nil },
    },
}
J.DireMaulWest["Magister Kalendris"] = {
    overview = "Magister Kalendris takes |cFF2959D3|Hspell:22917|h[Shadowform]|h|r and casts |cFF2959D3|Hspell:22919|h[Mind Flay]|h|r, |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r.",
    roles = {
        tank = { "Hold Kalendris's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:15654|h[Shadow Word: Pain]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r." },
    },
    overviewTree = {
        { 1, "Magister Kalendris", "Hold Kalendris's attention. Dispel |cFF2959D3|Hspell:15654|h[Shadow Word: Pain]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r. Interrupt |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r and |cFF2959D3|Hspell:7645|h[Dominate Mind]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Shadowform", "Magister Kalendris assumes a form of Shadow at 50% health remaining.  Shadowform reduces all damage received by 40% and increases Shadow damage inflicted by 40% for 4 min.", 1, 32, 22917, "spell_shadow_summonvoidwalker", nil },
        { 2, "Shadow Word: Pain", "Magister Kalendris utters a word of darkness, inflicting 280.7 Shadow damage to an enemy every 3 sec for 18 sec.", 1, 128, 15654, "spell_shadow_shadowwordpain", nil },
        { 2, "Mind Flay", "Magister Kalendris channels dark magic at a player, inflicting 240 Shadow damage every 1 sec for 3 sec and reducing the target's movement speed by 50%.", 1, 64, 22919, "spell_shadow_siphonmana", nil },
        { 2, "Mind Blast", "Magister Kalendris inflicts 20 Shadow damage to a player.", 1, 64, 15587, "spell_shadow_unholyfrenzy", nil },
        { 2, "Dominate Mind", "Magister Kalendris charms a player. Charmed players will fight for Magister Kalendris, but their melee attack speed is slowed by 100%. Dominate Mind lasts for 10 sec.", 1, 160, 7645, "spell_shadow_shadowworddominate", nil },
    },
    sections = {
        { 2, "Shadowform", "Magister Kalendris assumes a form of Shadow at 50% health remaining.  Shadowform reduces all damage received by 40% and increases Shadow damage inflicted by 40% for 4 min.", 0, 32, 22917, "spell_shadow_summonvoidwalker", nil },
        { 2, "Shadow Word: Pain", "Magister Kalendris utters a word of darkness, inflicting 280.7 Shadow damage to an enemy every 3 sec for 18 sec.", 0, 128, 15654, "spell_shadow_shadowwordpain", nil },
        { 2, "Mind Flay", "Magister Kalendris channels dark magic at a player, inflicting 240 Shadow damage every 1 sec for 3 sec and reducing the target's movement speed by 50%.", 0, 64, 22919, "spell_shadow_siphonmana", nil },
        { 2, "Mind Blast", "Magister Kalendris inflicts 20 Shadow damage to a player.", 0, 64, 15587, "spell_shadow_unholyfrenzy", nil },
        { 2, "Dominate Mind", "Magister Kalendris charms a player. Charmed players will fight for Magister Kalendris, but their melee attack speed is slowed by 100%. Dominate Mind lasts for 10 sec.", 0, 160, 7645, "spell_shadow_shadowworddominate", nil },
    },
}
J.DireMaulWest["Immol'thar"] = {
    overview = "Immol'thar is freed when the pylons fall. He summons Eyes of Immol'thar and teleports players with |cFF2959D3|Hspell:22950|h[Portal of Immol'thar]|h|r.",
    roles = {
        tank = { "Return to Immol'thar quickly after |cFF2959D3|Hspell:22950|h[Portal of Immol'thar]|h|r." },
        healer = { "Cure disease from |cFF2959D3|Hspell:16128|h[Infected Bite]|h|r." },
        dps = { "Kill the Eyes of Immol'thar quickly." },
    },
    overviewTree = {
        { 1, "Immol'thar", "Return to Immol'thar quickly after |cFF2959D3|Hspell:22950|h[Portal of Immol'thar]|h|r. Cure disease from |cFF2959D3|Hspell:16128|h[Infected Bite]|h|r. Kill the Eyes of Immol'thar quickly.", 0, 0, nil, nil, nil },
        { 1, "Eye of Immol'thar", "Immol'thar summons Eyes of Immol'thar that attack a random player.", 1, 2, nil, nil, 14430 },
        { 2, "Gaze of Immol'thar", "Eyes of Immol'thar slow player movement speed by 40%, reduce their Haste by 100%, and deal 50 Shadow damage every 0 sec for 4 sec. This effect stacks.", 2, 96, nil, nil, nil },
        { 2, "Portal of Immol'thar", "Immol'thar periodically summons players to its location and reduces their threat to zero.", 1, 1, 22950, "spell_arcane_portalironforge", nil },
        { 2, "Infected Bite", "Immol'thar bites a player and their nearest ally, inflicting 263.1 Nature damage every 10 sec and increasing their Physical damage taken by 116.9% for 3 min.", 1, 1028, 16128, "spell_shadow_callofbone", nil },
        { 2, "Frenzy", "Immol'thar increases its attack speed by 50% for 2 min.", 1, 32, nil, nil, nil },
        { 2, "Trample", "Immol'thar inflicts 8 Physical damage to all players within 10 yards.", 1, 4, 5568, "spell_nature_natureswrath", nil },
    },
    sections = {
        { 1, "Eye of Immol'thar", "Immol'thar summons Eyes of Immol'thar that attack a random player.", 0, 2, nil, nil, 14430 },
        { 2, "Gaze of Immol'thar", "Eyes of Immol'thar slow player movement speed by 40%, reduce their Haste by 100%, and deal 50 Shadow damage every 0 sec for 4 sec. This effect stacks.", 1, 96, nil, nil, nil },
        { 2, "Portal of Immol'thar", "Immol'thar periodically summons players to its location and reduces their threat to zero.", 0, 1, 22950, "spell_arcane_portalironforge", nil },
        { 2, "Infected Bite", "Immol'thar bites a player and their nearest ally, inflicting 263.1 Nature damage every 10 sec and increasing their Physical damage taken by 116.9% for 3 min.", 0, 1028, 16128, "spell_shadow_callofbone", nil },
        { 2, "Frenzy", "Immol'thar increases its attack speed by 50% for 2 min.", 0, 32, nil, nil, nil },
        { 2, "Trample", "Immol'thar inflicts 8 Physical damage to all players within 10 yards.", 0, 4, 5568, "spell_nature_natureswrath", nil },
    },
}
J.DireMaulWest["Prince Tortheldrin"] = {
    overview = "Prince Tortheldrin |cFF2959D3|Hspell:15589|h[Whirlwind]|h|rs, casts |cFF2959D3|Hspell:22920|h[Arcane Blast]|h|r and |cFF2959D3|Hspell:20537|h[Counterspell]|h|rs casters.",
    roles = {
        tank = { "Hold Tortheldrin's attention." },
        healer = { "Avoid his melee range during |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r." },
        dps = { "Melee should move out of |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r." },
    },
    overviewTree = {
        { 1, "Prince Tortheldrin", "Hold Tortheldrin's attention. Avoid his melee range during |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r. Melee should move out of |cFF2959D3|Hspell:15589|h[Whirlwind]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Arcane Blast", "Prince Tortheldrin inflicts 5847 Arcane damage to a player and knocks them back.", 1, 1, 22920, "spell_shadow_deathpact", nil },
        { 2, "Whirlwind", "Prince Tortheldrin inflicts 300 Physical damage to all players within 8 yards and knocks them back.", 1, 4, 15589, "ability_whirlwind", nil },
        { 2, "Counterspell", "Prince Tortheldrin interrupts the spellcasting of a player and prevents further spellcasting for 15 sec.", 1, 0, 20537, "spell_frost_iceshock", nil },
        { 2, "Summon", "When no enemies are in melee range, Prince Tortheldrin summons an enemy to him.", 1, 0, 22995, "spell_arcane_portalironforge", nil },
        { 2, "Arcane Shot", "Prince Tortheldrin inflicts 7 Arcane damage to a distant enemy.", 1, 4, nil, nil, nil },
    },
    sections = {
        { 2, "Arcane Blast", "Prince Tortheldrin inflicts 5847 Arcane damage to a player and knocks them back.", 0, 1, 22920, "spell_shadow_deathpact", nil },
        { 2, "Whirlwind", "Prince Tortheldrin inflicts 300 Physical damage to all players within 8 yards and knocks them back.", 0, 4, 15589, "ability_whirlwind", nil },
        { 2, "Counterspell", "Prince Tortheldrin interrupts the spellcasting of a player and prevents further spellcasting for 15 sec.", 0, 0, 20537, "spell_frost_iceshock", nil },
        { 2, "Summon", "When no enemies are in melee range, Prince Tortheldrin summons an enemy to him.", 0, 0, 22995, "spell_arcane_portalironforge", nil },
        { 2, "Arcane Shot", "Prince Tortheldrin inflicts 7 Arcane damage to a distant enemy.", 0, 4, nil, nil, nil },
    },
}
J.DireMaulWest["Tzu'see (Rare)"] = {
    overview = "Tzu'see is a rare rogue who |cFF2959D3|Hspell:12540|h[Gouge]|h|rs and |cFF2959D3|Hspell:21060|h[Blind]|h|rs players.",
    roles = {
        tank = { "Taunt Tzu'see back after |cFF2959D3|Hspell:12540|h[Gouge]|h|r." },
        healer = { "Dispel |cFF2959D3|Hspell:21060|h[Blind]|h|r." },
        dps = { "Attack from behind Tzu'see." },
    },
    overviewTree = {
        { 1, "Tzu'see (Rare)", "Taunt Tzu'see back after |cFF2959D3|Hspell:12540|h[Gouge]|h|r. Dispel |cFF2959D3|Hspell:21060|h[Blind]|h|r. Attack from behind Tzu'see.", 0, 0, nil, nil, nil },
        { 2, "Gouge", "Tzu'see inflicts 20 damage to a player and stuns them for up to 4 sec. They will automatically stop attacking. Target must be facing them. Any damage received by the stunned target will revive it.", 1, 0, 12540, "ability_gouge", nil },
        { 2, "Blind", "Tzu'see blinds the target, causing them to wander confused for up to 10 sec. Any damage caused will remove the effect.", 1, 0, 21060, "spell_shadow_mindsteal", nil },
        { 2, "Sinister Strike", "Tzu'see inflicts normal damage plus 2 to a player.", 1, 0, 15667, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Backstab", "Tzu'see inflicts normal damage plus 20 to a player, but only if attacking from behind.", 1, 0, 15657, "ability_backstab", nil },
    },
}
J.DireMaulWest["Lord Hel'nurath"] = {
    overview = "Lord Hel'nurath is a dreadlord summoned through a warlock ritual. He |cFF2959D3|Hspell:20812|h[Cripple]|h|rs and casts |cFF2959D3|Hspell:22665|h[Shadow Bolt Volley]|h|r.",
    roles = {
        tank = { "Hold Hel'nurath's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:20812|h[Cripple]|h|r and heal through |cFF2959D3|Hspell:22665|h[Shadow Bolt Volley]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:22665|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Lord Hel'nurath", "Hold Hel'nurath's attention. Dispel |cFF2959D3|Hspell:20812|h[Cripple]|h|r and heal through |cFF2959D3|Hspell:22665|h[Shadow Bolt Volley]|h|r. Interrupt |cFF2959D3|Hspell:22665|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Cripple", "Increased the time between a player's attacks by 100% and its movement by 50%, in addition to reducing its Strength by 50%. Lasts 15 sec.", 1, 0, 20812, "spell_shadow_cripple", nil },
        { 2, "Shadow Bolt Volley", "Lord Hel'nurath hurls missiles of dark magic, inflicting Shadow damage to nearby players.", 1, 0, 22665, "spell_shadow_shadowbolt", nil },
    },
}

J.DireMaulNorth = J.DireMaulNorth or {}
J.DireMaulNorth["Guard Mol'dar"] = {
    overview = "Guard Mol'dar calls for help and goes into a |cFF2959D3Frenzy|r at 50% health.",
    roles = {
        tank = { "Pick up any ogres that answer Mol'dar's call." },
        healer = { "Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals." },
        dps = { "Burn Mol'dar quickly after he enters |cFF2959D3Frenzy|r." },
    },
    overviewTree = {
        { 1, "Guard Mol'dar", "Pick up any ogres that answer Mol'dar's call. Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals. Burn Mol'dar quickly after he enters |cFF2959D3Frenzy|r.", 0, 0, nil, nil, nil },
        { 2, "Shield Bash", "Guard Mol'dar inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 1, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Mol'dar charges a player, knocking them back and inflicting Physical damage to them.", 1, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Mol'dar inflicts Physical damage to a player.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Mol'dar casts Frenzy and calls for help at 50% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Mol'dar attacks 50% faster for 2 min.", 2, 0, nil, nil, nil },
    },
    stages = {
        { "Intruder Alert!", "Guard Mol'dar casts Frenzy and calls for help at 50% health remaining.", 0 },
    },
    sections = {
        { 2, "Shield Bash", "Guard Mol'dar inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 0, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Mol'dar charges a player, knocking them back and inflicting Physical damage to them.", 0, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Mol'dar inflicts Physical damage to a player.", 0, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Mol'dar casts Frenzy and calls for help at 50% health remaining.", 0, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Mol'dar attacks 50% faster for 2 min.", 1, 0, nil, nil, nil },
    },
}
J.DireMaulNorth["Stomper Kreeg"] = {
    overview = "Stomper Kreeg enters a |cFF2959D3|Hspell:22835|h[Drunken Rage]|h|r at 50% health, spitting booze and spinning through the group.",
    roles = {
        tank = { "Use a cooldown when Kreeg enters |cFF2959D3|Hspell:22835|h[Drunken Rage]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:15577|h[Whirlwind]|h|r and |cFF2959D3|Hspell:16740|h[War Stomp]|h|r." },
        dps = { "Melee should move out of |cFF2959D3|Hspell:15577|h[Whirlwind]|h|r." },
    },
    overviewTree = {
        { 1, "Stomper Kreeg", "Use a cooldown when Kreeg enters |cFF2959D3|Hspell:22835|h[Drunken Rage]|h|r. Heal through |cFF2959D3|Hspell:15577|h[Whirlwind]|h|r and |cFF2959D3|Hspell:16740|h[War Stomp]|h|r. Melee should move out of |cFF2959D3|Hspell:15577|h[Whirlwind]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Booze Spit", "Stomper Kreeg spits booze at all players in a cone in front of him.  Players hit by Booze Spit have their chance to hit reduced by 75% and are inebriated for 10 sec.", 1, 0, 22833, "inv_drink_05", nil },
        { 2, "War Stomp", "Stomper Kreeg knocks back all players within 5 yards.", 1, 0, 16740, "ability_bullrush", nil },
        { 2, "Whirlwind", "Stomper Kreeg inflicts Physical damage to all players within 8 yards.", 1, 0, 15577, "ability_whirlwind", nil },
        { 0, "You Made Me Spill My Drink!", "Stomper Kreeg enters a Drunken Rage and casts Frenzy at 50% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Frenzy", "Stomper Kreeg attacks 50% faster for 2 min.", 2, 0, nil, nil, nil },
        { 2, "Drunken Rage", "Stomper Kreeg begins setting the threat of his current target to zero each time he attacks a player in melee combat.  Drunken Rage also increases the movement speed of Stomper Kreeg by 100% for 1 min.", 2, 0, 22835, "spell_shadow_sacrificialshield", nil },
    },
    stages = {
        { "You Made Me Spill My Drink!", "Stomper Kreeg enters a Drunken Rage and casts Frenzy at 50% health remaining.", 0 },
    },
    sections = {
        { 2, "Booze Spit", "Stomper Kreeg spits booze at all players in a cone in front of him.  Players hit by Booze Spit have their chance to hit reduced by 75% and are inebriated for 10 sec.", 0, 0, 22833, "inv_drink_05", nil },
        { 2, "War Stomp", "Stomper Kreeg knocks back all players within 5 yards.", 0, 0, 16740, "ability_bullrush", nil },
        { 2, "Whirlwind", "Stomper Kreeg inflicts Physical damage to all players within 8 yards.", 0, 0, 15577, "ability_whirlwind", nil },
        { 0, "You Made Me Spill My Drink!", "Stomper Kreeg enters a Drunken Rage and casts Frenzy at 50% health remaining.", 0, 33, nil, nil, nil },
        { 2, "Frenzy", "Stomper Kreeg attacks 50% faster for 2 min.", 1, 0, nil, nil, nil },
        { 2, "Drunken Rage", "Stomper Kreeg begins setting the threat of his current target to zero each time he attacks a player in melee combat.  Drunken Rage also increases the movement speed of Stomper Kreeg by 100% for 1 min.", 1, 0, 22835, "spell_shadow_sacrificialshield", nil },
    },
}
J.DireMaulNorth["Guard Fengus"] = {
    overview = "Guard Fengus calls for help and goes into a |cFF2959D3Frenzy|r at 50% health.",
    roles = {
        tank = { "Pick up any ogres that answer Fengus's call." },
        healer = { "Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals." },
        dps = { "Burn Fengus quickly after he enters |cFF2959D3Frenzy|r." },
    },
    overviewTree = {
        { 1, "Guard Fengus", "Pick up any ogres that answer Fengus's call. Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals. Burn Fengus quickly after he enters |cFF2959D3Frenzy|r.", 0, 0, nil, nil, nil },
        { 2, "Shield Bash", "Guard Fengus inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 1, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Fengus charges a player, knocking them back and inflicting Physical damage to them.", 1, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Fengus inflicts Physical damage to a player.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Fengus casts Frenzy and calls for help at 50% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Fengus attacks 50% faster for 2 min.", 2, 0, nil, nil, nil },
    },
    stages = {
        { "Intruder Alert!", "Guard Fengus casts Frenzy and calls for help at 50% health remaining.", 0 },
    },
    sections = {
        { 2, "Shield Bash", "Guard Fengus inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 0, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Fengus charges a player, knocking them back and inflicting Physical damage to them.", 0, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Fengus inflicts Physical damage to a player.", 0, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Fengus casts Frenzy and calls for help at 50% health remaining.", 0, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Fengus attacks 50% faster for 2 min.", 1, 0, nil, nil, nil },
    },
}
J.DireMaulNorth["Guard Slip'kik"] = {
    overview = "Guard Slip'kik calls for help and goes into a |cFF2959D3Frenzy|r at 50% health.",
    roles = {
        tank = { "Pick up any ogres that answer Slip'kik's call." },
        healer = { "Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals." },
        dps = { "Burn Slip'kik quickly after he enters |cFF2959D3Frenzy|r." },
    },
    overviewTree = {
        { 1, "Guard Slip'kik", "Pick up any ogres that answer Slip'kik's call. Avoid his melee range so |cFF2959D3|Hspell:11972|h[Shield Bash]|h|r does not interrupt your heals. Burn Slip'kik quickly after he enters |cFF2959D3Frenzy|r.", 0, 0, nil, nil, nil },
        { 2, "Shield Bash", "Guard Slip'kik inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 1, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Slip'kik charges a player, knocking them back and inflicting Physical damage to them.", 1, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Slip'kik inflicts Physical damage to a player.", 1, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Slip'kik casts Frenzy and calls for help at 50% health remaining.", 1, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Slip'kik attacks 60% faster for 2 min.", 2, 0, nil, nil, nil },
    },
    stages = {
        { "Intruder Alert!", "Guard Slip'kik casts Frenzy and calls for help at 50% health remaining.", 0 },
    },
    sections = {
        { 2, "Shield Bash", "Guard Slip'kik inflicts Physical damage to a player and interrupts any spell being cast for 8 sec.", 0, 0, 11972, "ability_warrior_shieldbash", nil },
        { 2, "Shield Charge", "Guard Slip'kik charges a player, knocking them back and inflicting Physical damage to them.", 0, 0, 15749, "ability_warrior_charge", nil },
        { 2, "Strike", "Guard Slip'kik inflicts Physical damage to a player.", 0, 0, nil, "ability_rogue_ambush", nil },
        { 0, "Intruder Alert!", "Guard Slip'kik casts Frenzy and calls for help at 50% health remaining.", 0, 33, nil, nil, nil },
        { 2, "Frenzy", "Guard Slip'kik attacks 60% faster for 2 min.", 1, 0, nil, nil, nil },
    },
}
J.DireMaulNorth["Captain Kromcrush"] = {
    overview = "Captain Kromcrush summons two Gordok Reavers at 50% health and uses |cFF2959D3|Hspell:22857|h[Retaliation]|h|r at 25%.",
    roles = {
        tank = { "Pick up the Gordok Reavers, and taunt Kromcrush back after |cFF2959D3Frightening Shout|r." },
        healer = { "Expect heavy damage on the tank when the Reavers arrive." },
        dps = { "Stop melee attacks while |cFF2959D3|Hspell:22857|h[Retaliation]|h|r is active." },
    },
    overviewTree = {
        { 1, "Captain Kromcrush", "Pick up the Gordok Reavers, and taunt Kromcrush back after |cFF2959D3Frightening Shout|r. Expect heavy damage on the tank when the Reavers arrive. Stop melee attacks while |cFF2959D3|Hspell:22857|h[Retaliation]|h|r is active.", 0, 0, nil, nil, nil },
        { 2, "Frightening Shout", "Captain Kromcrush causes all players within 8 yards to run in fear for 8 sec.", 1, 0, nil, nil, nil },
        { 2, "Mortal Cleave", "Captain Kromcrush inflicts Physical damage to a player and an additional player adjacent to the first.  Mortal Cleave reduces all healing to affected players by 50% for 5 sec.", 1, 4, 22859, "ability_warrior_savageblow", nil },
        { 0, "Intruder Alert!", "Captain Kromcrush summons two Gordok Reavers to aid him in battle when he reaches 50% health remaining.", 1, 32, nil, nil, nil },
        { 1, "Gordok Reaver", "", 2, 1, nil, nil, 10709 },
        { 2, "Cleave", "The Gordok Reaver inflicts Physical damage to a player and an additional player adjacent to the first.", 3, 0, nil, "ability_warrior_cleave", nil },
        { 2, "Sunder Armor", "The Gordok Reaver reduces the armor of a player, increasing the Physical damage they receive.  Sunder Armor stacks up to 5 charges and lasts 30 sec.", 3, 0, nil, "ability_warrior_sunder", nil },
        { 2, "Mortal Strike", "The Gordok Reaver inflicts Physical damage to a player.  Players affected by Mortal Strike receive 50% less healing for 5 sec.", 3, 4, nil, "ability_warrior_savageblow", nil },
        { 0, "Bring it on!", "Captain Kromcrush activates Retaliation with when he reaches 25% health remaining.", 1, 34, nil, nil, nil },
        { 2, "Retaliation", "Captain Kromcrush retaliates against all players who strike him in melee combat for 15 sec, inflicting Physical damage.", 2, 0, 22857, "ability_warrior_challange", nil },
    },
    stages = {
        { "Intruder Alert!", "Captain Kromcrush summons two Gordok Reavers to aid him in battle when he reaches 50% health remaining.", 0 },
        { "Bring it on!", "Captain Kromcrush activates Retaliation with when he reaches 25% health remaining.", 0 },
    },
    sections = {
        { 2, "Frightening Shout", "Captain Kromcrush causes all players within 8 yards to run in fear for 8 sec.", 0, 0, nil, nil, nil },
        { 2, "Mortal Cleave", "Captain Kromcrush inflicts Physical damage to a player and an additional player adjacent to the first.  Mortal Cleave reduces all healing to affected players by 50% for 5 sec.", 0, 4, 22859, "ability_warrior_savageblow", nil },
        { 0, "Intruder Alert!", "Captain Kromcrush summons two Gordok Reavers to aid him in battle when he reaches 50% health remaining.", 0, 32, nil, nil, nil },
        { 1, "Gordok Reaver", "", 1, 1, nil, nil, 10709 },
        { 2, "Cleave", "The Gordok Reaver inflicts Physical damage to a player and an additional player adjacent to the first.", 2, 0, nil, "ability_warrior_cleave", nil },
        { 2, "Sunder Armor", "The Gordok Reaver reduces the armor of a player, increasing the Physical damage they receive.  Sunder Armor stacks up to 5 charges and lasts 30 sec.", 2, 0, nil, "ability_warrior_sunder", nil },
        { 2, "Mortal Strike", "The Gordok Reaver inflicts Physical damage to a player.  Players affected by Mortal Strike receive 50% less healing for 5 sec.", 2, 4, nil, "ability_warrior_savageblow", nil },
        { 0, "Bring it on!", "Captain Kromcrush activates Retaliation with when he reaches 25% health remaining.", 0, 34, nil, nil, nil },
        { 2, "Retaliation", "Captain Kromcrush retaliates against all players who strike him in melee combat for 15 sec, inflicting Physical damage.", 1, 0, 22857, "ability_warrior_challange", nil },
    },
}
J.DireMaulNorth["King Gordok"] = {
    overview = "King Gordok fights alongside Cho'Rush the Observer, who takes on a priest, shaman or mage role.",
    roles = {
        tank = { "Pick up Gordok and Cho'Rush, and use cooldowns for |cFF2959D3|Hspell:15708|h[Mortal Strike]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:16727|h[War Stomp]|h|r and |cFF2959D3|Hspell:15708|h[Mortal Strike]|h|r." },
        dps = { "Kill Cho'Rush first, then King Gordok." },
    },
    overviewTree = {
        { 1, "King Gordok", "King Gordok charges players and uses Mortal Strike on the tank. Kill him first.", 0, 0, nil, nil, 11583 },
        { 2, "Berserker Charge", "King Gordok charges a random player, knocking them up in the air and inflicting Physical damage.", 1, 0, 22886, "ability_warrior_charge", nil },
        { 2, "Sunder Armor", "King Gordok reduces a player's armor for 30 sec, increasing the physical damage they receive.  Sunder Armor stacks up to 5 charges.", 1, 0, 15572, "ability_warrior_sunder", nil },
        { 2, "Mortal Strike", "King Gordok inflicts Physical damage on a player.  Mortal Strike reduces healing received by 50% for 5 sec.", 1, 4, 15708, "ability_warrior_savageblow", nil },
        { 2, "War Stomp", "King Gordok inflicts Physical damage to all players within 5 yards and stuns them for 5 sec.", 1, 0, 16727, "ability_bullrush", nil },
        { 1, "Cho'Rush the Observer", "Cho'Rush fights as a priest, shaman or mage. Off-tank or crowd control him away from the King, and leave him alive for the tribute run.", 0, 0, nil, nil, 11537 },
        { 0, "What Kind of Ogre do I Feel Like Today?", "Cho'Rush the Observer will choose to be either a Priest, a Shaman, or a Mage when he spawns.", 1, 0, nil, nil, nil },
        { 0, "Cho'Rush the Priest", "", 2, 0, nil, nil, nil },
        { 2, "Heal", "Cho'Rush the Observer heals himself or an ally.", 3, 64, 11642, "spell_holy_heal", nil },
        { 2, "Mind Blast", "Cho'Rush the Observer inflicts Shadow damage to a player.", 3, 64, 17194, "spell_shadow_unholyfrenzy", nil },
        { 2, "Power Word: Shield", "Cho'Rush the Observer gives himself or an ally a shield of Holy energy that absorbs damage, and prevents spellcasting from interruption.  Power Word: Shield lasts for 30 sec or until it absorbs too much damage.", 3, 128, 17139, "spell_holy_powerwordshield", nil },
        { 2, "Psychic Scream", "Cho'Rush the Observer makes all players within 8 yards run in fear for 4 sec.", 3, 160, 22884, "spell_shadow_psychicscream", nil },
        { 0, "Cho'Rush the Shaman", "", 2, 0, nil, nil, nil },
        { 2, "Chain Lightning", "Cho'Rush the Observer inflicts Nature damage to a player and up to 2 targets nearby.", 3, 64, nil, "spell_nature_chainlightning", nil },
        { 2, "Healing Wave", "Cho'Rush the Observer heals himself or an ally.", 3, 64, nil, "spell_nature_magicimmunity", nil },
        { 1, "Earthgrab Totem", "Cho'Rush the Observer summons an Earthgrab Totem by his side that lasts for 30 sec.", 3, 0, nil, nil, 2420 },
        { 2, "Earthgrab", "The Earthgrab Totem immobilizes all players within 10 yards every 5 seconds.", 4, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Cho'Rush the Observer inflicts Nature damage to a player.", 3, 64, nil, "spell_nature_lightning", nil },
        { 0, "Cho'Rush the Mage", "", 2, 0, nil, nil, nil },
        { 2, "Arcane Explosion", "Cho'Rush the Observer inflicts Arcane damage to all players within 10 yards.", 3, 64, nil, "spell_nature_wispsplode", nil },
        { 2, "Bloodlust", "Cho'Rush the Observer gives himself or an ally Bloodlust.  Affected enemies have their melee attack speed increased by 60% for 30 sec.", 3, 128, nil, "spell_nature_bloodlust", nil },
        { 2, "Fireball", "Cho'Rush the Observer inflicts Fire damage to a player.", 3, 64, nil, "spell_fire_flamebolt", nil },
        { 2, "Frost Nova", "Cho'Rush the Observer inflicts Frost damage to all players within 10 yards.  Frost Nova immobilizes affected players for 8 sec.", 3, 128, nil, "spell_frost_frostnova", nil },
        { 0, "Tribute Run", "Kill only King Gordok and the Gordok Tribute chest that appears afterwards holds an extra item for every named ogre still alive: Guard Mol'dar, Stomper Kreeg, Guard Fengus, Guard Slip'kik, Captain Kromcrush and Cho'Rush the Observer. Spared ogres drop no loot of their own.\n\n• Guard Mol'dar: avoid him. He carries the Gordok Inner Door Key, so open that door with a rogue's Pick Lock (300), a Large Seaforium Charge or a Truesilver Skeleton Key.\n• Stomper Kreeg: sneak past while he sleeps.\n• Guard Fengus: stay clear of him and take the Gordok Courtyard Key from his chest while he walks away.\n• Guard Slip'kik: repair the Broken Trap near Knot Thimblejack with a Thorium Widget and Frost Oil to freeze him, then go past.\n• Captain Kromcrush: one player wears a Gordok Ogre Suit to fool him. Knot Thimblejack makes one from an Ogre Tannin (from the Ogre Tannin Basket), 4 Bolt of Runecloth, 8 Rugged Leather and 2 Rune Thread.\n• Cho'Rush the Observer: off-tank or crowd control him and kill King Gordok first. He turns friendly when the King dies.\n\nAfterwards, speak to Mizzle the Crafty twice. He crowns the group King of the Gordok and spawns the Gordok Tribute. Guards left alive also give 2-hour buffs: Mol'dar's Moxie (Stamina), Fengus' Ferocity (Attack Power) and Slip'kik's Savvy (spell critical strike). Stomper Kreeg sells drinks.", 0, 0, nil, nil, nil },
    },
    stages = {
        { "What Kind of Ogre do I Feel Like Today?", "Cho'Rush the Observer will choose to be either a Priest, a Shaman, or a Mage when he spawns.", 1 },
    },
    sections = {
        { 1, "King Gordok", "", 0, 0, nil, nil, 11583 },
        { 2, "Berserker Charge", "King Gordok charges a random player, knocking them up in the air and inflicting Physical damage.", 1, 0, 22886, "ability_warrior_charge", nil },
        { 2, "Sunder Armor", "King Gordok reduces a player's armor for 30 sec, increasing the physical damage they receive.  Sunder Armor stacks up to 5 charges.", 1, 0, 15572, "ability_warrior_sunder", nil },
        { 2, "Mortal Strike", "King Gordok inflicts Physical damage on a player.  Mortal Strike reduces healing received by 50% for 5 sec.", 1, 4, 15708, "ability_warrior_savageblow", nil },
        { 2, "War Stomp", "King Gordok inflicts Physical damage to all players within 5 yards and stuns them for 5 sec.", 1, 0, 16727, "ability_bullrush", nil },
        { 1, "Cho'Rush the Observer", "", 0, 0, nil, nil, 11537 },
        { 0, "What Kind of Ogre do I Feel Like Today?", "Cho'Rush the Observer will choose to be either a Priest, a Shaman, or a Mage when he spawns.", 1, 0, nil, nil, nil },
        { 0, "Cho'Rush the Priest", "", 2, 0, nil, nil, nil },
        { 2, "Heal", "Cho'Rush the Observer heals himself or an ally.", 3, 64, 11642, "spell_holy_heal", nil },
        { 2, "Mind Blast", "Cho'Rush the Observer inflicts Shadow damage to a player.", 3, 64, 17194, "spell_shadow_unholyfrenzy", nil },
        { 2, "Power Word: Shield", "Cho'Rush the Observer gives himself or an ally a shield of Holy energy that absorbs damage, and prevents spellcasting from interruption.  Power Word: Shield lasts for 30 sec or until it absorbs too much damage.", 3, 128, 17139, "spell_holy_powerwordshield", nil },
        { 2, "Psychic Scream", "Cho'Rush the Observer makes all players within 8 yards run in fear for 4 sec.", 3, 160, 22884, "spell_shadow_psychicscream", nil },
        { 0, "Cho'Rush the Shaman", "", 2, 0, nil, nil, nil },
        { 2, "Chain Lightning", "Cho'Rush the Observer inflicts Nature damage to a player and up to 2 targets nearby.", 3, 64, nil, "spell_nature_chainlightning", nil },
        { 2, "Healing Wave", "Cho'Rush the Observer heals himself or an ally.", 3, 64, nil, "spell_nature_magicimmunity", nil },
        { 1, "Earthgrab Totem", "Cho'Rush the Observer summons an Earthgrab Totem by his side that lasts for 30 sec.", 3, 0, nil, nil, 2420 },
        { 2, "Earthgrab", "The Earthgrab Totem immobilizes all players within 10 yards every 5 seconds.", 4, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "Cho'Rush the Observer inflicts Nature damage to a player.", 3, 64, nil, "spell_nature_lightning", nil },
        { 0, "Cho'Rush the Mage", "", 2, 0, nil, nil, nil },
        { 2, "Arcane Explosion", "Cho'Rush the Observer inflicts Arcane damage to all players within 10 yards.", 3, 64, nil, "spell_nature_wispsplode", nil },
        { 2, "Bloodlust", "Cho'Rush the Observer gives himself or an ally Bloodlust.  Affected enemies have their melee attack speed increased by 60% for 30 sec.", 3, 128, nil, "spell_nature_bloodlust", nil },
        { 2, "Fireball", "Cho'Rush the Observer inflicts Fire damage to a player.", 3, 64, nil, "spell_fire_flamebolt", nil },
        { 2, "Frost Nova", "Cho'Rush the Observer inflicts Frost damage to all players within 10 yards.  Frost Nova immobilizes affected players for 8 sec.", 3, 128, nil, "spell_frost_frostnova", nil },
    },
}

J.StratholmeMainGate = J.StratholmeMainGate or {}
J.StratholmeMainGate["Ezra Grimm"] = {
    overview = "Ezra Grimm stuns players with |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r and breathes fire with |cFF2959D3|Hspell:17294|h[Flame Breath]|h|r.",
    roles = {
        tank = { "Face Ezra away from the group." },
        healer = { "Heal players caught in |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r." },
    },
    overviewTree = {
        { 1, "Ezra Grimm", "Face Ezra away from the group. Heal players caught in |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r. Move out of |cFF2959D3|Hspell:7964|h[Smoke Bomb]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Smoke Bomb", "Ezra Grimm casts a smoke bomb, stunning nearby players for 4 sec.", 1, 0, 7964, "ability_hibernation", nil },
        { 2, "Flame Breath", "Ezra Grimm inflicts 20 Fire damage to players in a cone in front of him.", 1, 0, 17294, "spell_fire_fire", nil },
    },
}
J.StratholmeMainGate["The Unforgiven"] = {
    overview = "The Unforgiven is a vengeful spirit surrounded by Vengeful Phantoms, casting |cFF2959D3|Hspell:15499|h[Frost Shock]|h|r and |cFF2959D3Unrelenting Anguish|r.",
    roles = {
        tank = { "Pick up the Vengeful Phantoms." },
        healer = { "Heal through |cFF2959D3Unrelenting Anguish|r and dispel |cFF2959D3|Hspell:15499|h[Frost Shock]|h|r." },
        dps = { "Interrupt |cFF2959D3Unrelenting Anguish|r." },
    },
    overviewTree = {
        { 1, "The Unforgiven", "Pick up the Vengeful Phantoms. Heal through |cFF2959D3Unrelenting Anguish|r and dispel |cFF2959D3|Hspell:15499|h[Frost Shock]|h|r. Interrupt |cFF2959D3Unrelenting Anguish|r.", 0, 0, nil, nil, nil },
        { 2, "Unrelenting Anguish", "The Unforgiven channels a wave of pain and sorrow into the victim, slowing the target by 15% and inflicting 7 Shadow damage every 1 sec for 5 sec.", 1, 68, nil, nil, nil },
        { 1, "Vengeful Phantom", "The Unforgiven is accompanied by four Vengeful Phantoms.", 1, 3, nil, nil, 146 },
        { 2, "Frost Shock", "Vengeful Phantom shocks player with ice, inflicting 537.9 Frost damage and reducing their movement speed by 50% for 8 sec.", 2, 128, nil, "spell_frost_frostshock", nil },
    },
    sections = {
        { 2, "Unrelenting Anguish", "The Unforgiven channels a wave of pain and sorrow into the victim, slowing the target by 15% and inflicting 7 Shadow damage every 1 sec for 5 sec.", 0, 68, nil, nil, nil },
        { 1, "Vengeful Phantom", "The Unforgiven is accompanied by four Vengeful Phantoms.", 0, 3, nil, nil, 146 },
        { 2, "Frost Shock", "Vengeful Phantom shocks player with ice, inflicting 537.9 Frost damage and reducing their movement speed by 50% for 8 sec.", 1, 128, nil, "spell_frost_frostshock", nil },
    },
}
J.StratholmeMainGate["Postmaster Malown"] = {
    overview = "Postmaster Malown appears after three postboxes are opened, curses players and fears them.",
    roles = {
        tank = { "Taunt Malown back after |cFF2959D3|Hspell:12542|h[Fear]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:12741|h[Curse of Weakness]|h|r and |cFF2959D3|Hspell:13338|h[Curse of Tongues]|h|r." },
        dps = { "Kill the Undead Postmen quickly." },
    },
    overviewTree = {
        { 1, "Postmaster Malown", "Taunt Malown back after |cFF2959D3|Hspell:12542|h[Fear]|h|r. Remove |cFF2959D3|Hspell:12741|h[Curse of Weakness]|h|r and |cFF2959D3|Hspell:13338|h[Curse of Tongues]|h|r. Kill the Undead Postmen quickly.", 0, 0, nil, nil, nil },
        { 0, "The Mail Must Flow", "Postmaster Malown sends Undead Postmen after any who disturb a postbox. After three disturbances, the Postmaster himself arrives to address the issue.", 1, 0, nil, nil, nil },
        { 1, "Undead Postman", "", 2, 0, nil, nil, 10668 },
        { 2, "Incorporeal Defense", "Undead Postmen have a 50% increased chance to dodge attacks.", 3, 0, nil, nil, nil },
        { 2, "Call of the Grave", "The Undead Postman inflicts 10 Shadow damage to an enemy after 60 sec.", 3, 0, nil, "spell_shadow_chilltouch", nil },
        { 2, "Wailing Dead", "The Undead Postman's wail reduces all attributes of nearby enemies by 1% for 6 sec.", 3, 0, 7713, "spell_shadow_possession", nil },
        { 2, "Fear", "Postmaster Malown strikes fear in an enemy, causing it to flee in terror for 4 sec. Only 1 target can be feared at a time.", 1, 128, 12542, "spell_shadow_possession", nil },
        { 2, "Curse of Weakness", "Postmaster Malown reduces the Physical damage dealt of nearby enemies by 1% for 2 min.", 1, 256, 12741, "spell_shadow_curseofmannoroth", nil },
        { 2, "Backhand", "Postmaster Malown backhands an enemy, stunning it for 2 sec.", 1, 0, 6253, "inv_gauntlets_05", nil },
        { 2, "Curse of Tongues", "Postmaster Malown forces an enemy to speak in Demonic, reducing its casting speed by 50% for 15 sec.", 1, 256, 13338, "spell_shadow_curseoftounges", nil },
    },
    stages = {
        { "The Mail Must Flow", "Postmaster Malown sends Undead Postmen after any who disturb a postbox. After three disturbances, the Postmaster himself arrives to address the issue.", 0 },
    },
    sections = {
        { 0, "The Mail Must Flow", "Postmaster Malown sends Undead Postmen after any who disturb a postbox. After three disturbances, the Postmaster himself arrives to address the issue.", 0, 0, nil, nil, nil },
        { 1, "Undead Postman", "", 1, 0, nil, nil, 10668 },
        { 2, "Incorporeal Defense", "Undead Postmen have a 50% increased chance to dodge attacks.", 2, 0, nil, nil, nil },
        { 2, "Call of the Grave", "The Undead Postman inflicts 10 Shadow damage to an enemy after 60 sec.", 2, 0, nil, "spell_shadow_chilltouch", nil },
        { 2, "Wailing Dead", "The Undead Postman's wail reduces all attributes of nearby enemies by 1% for 6 sec.", 2, 0, 7713, "spell_shadow_possession", nil },
        { 2, "Fear", "Postmaster Malown strikes fear in an enemy, causing it to flee in terror for 4 sec. Only 1 target can be feared at a time.", 0, 128, 12542, "spell_shadow_possession", nil },
        { 2, "Curse of Weakness", "Postmaster Malown reduces the Physical damage dealt of nearby enemies by 1% for 2 min.", 0, 256, 12741, "spell_shadow_curseofmannoroth", nil },
        { 2, "Backhand", "Postmaster Malown backhands an enemy, stunning it for 2 sec.", 0, 0, 6253, "inv_gauntlets_05", nil },
        { 2, "Curse of Tongues", "Postmaster Malown forces an enemy to speak in Demonic, reducing its casting speed by 50% for 15 sec.", 0, 256, 13338, "spell_shadow_curseoftounges", nil },
    },
}
J.StratholmeMainGate["Hearthsinger Forresten"] = {
    overview = "Hearthsinger Forresten puts players to sleep with |cFF2959D3|Hspell:16798|h[Enchanting Lullaby]|h|r and fires |cFF2959D3|Hspell:14443|h[Multi-Shot]|h|r.",
    roles = {
        tank = { "Hold Forresten's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:16798|h[Enchanting Lullaby]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:16798|h[Enchanting Lullaby]|h|r." },
    },
    overviewTree = {
        { 1, "Hearthsinger Forresten", "Hold Forresten's attention. Dispel |cFF2959D3|Hspell:16798|h[Enchanting Lullaby]|h|r. Interrupt |cFF2959D3|Hspell:16798|h[Enchanting Lullaby]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Enchanting Lullaby", "Hearthsinger Forresten lulls a player to sleep, stunning them for 10 sec or until they take damage.", 1, 192, 16798, "spell_shadow_soothingkiss", nil },
        { 2, "Demoralizing Shout", "Hearthsinger Forresten shouts, reducing the Stamina and primary stats of all players within 10 yards by 20% for 30 sec.", 1, 0, nil, "ability_warrior_warcry", nil },
        { 2, "Incorporeal Defense", "Hearthsinger Forresten's chance to dodge attacks is increased by 50%.", 1, 0, nil, nil, nil },
        { 2, "Multi-Shot", "Hearthsinger Forresten inflicts 225 Physical damage to up 10 players in front of him.", 1, 4, 14443, "ability_upgrademoonglaive", nil },
    },
    sections = {
        { 2, "Enchanting Lullaby", "Hearthsinger Forresten lulls a player to sleep, stunning them for 10 sec or until they take damage.", 0, 192, 16798, "spell_shadow_soothingkiss", nil },
        { 2, "Demoralizing Shout", "Hearthsinger Forresten shouts, reducing the Stamina and primary stats of all players within 10 yards by 20% for 30 sec.", 0, 0, nil, "ability_warrior_warcry", nil },
        { 2, "Incorporeal Defense", "Hearthsinger Forresten's chance to dodge attacks is increased by 50%.", 0, 0, nil, nil, nil },
        { 2, "Multi-Shot", "Hearthsinger Forresten inflicts 225 Physical damage to up 10 players in front of him.", 0, 4, 14443, "ability_upgrademoonglaive", nil },
    },
}
J.StratholmeMainGate["Timmy the Cruel"] = {
    overview = "Timmy the Cruel |cFF2959D3|Hspell:8599|h[Enrage]|h|rs and tears into his target with |cFF2959D3|Hspell:17470|h[Ravenous Claw]|h|r.",
    roles = {
        tank = { "Use cooldowns when Timmy |cFF2959D3|Hspell:8599|h[Enrage]|h|rs." },
        healer = { "Heal through |cFF2959D3|Hspell:17470|h[Ravenous Claw]|h|r on the tank." },
        dps = { "Attack from behind Timmy." },
    },
    overviewTree = {
        { 1, "Timmy the Cruel", "Use cooldowns when Timmy |cFF2959D3|Hspell:8599|h[Enrage]|h|rs. Heal through |cFF2959D3|Hspell:17470|h[Ravenous Claw]|h|r on the tank. Attack from behind Timmy.", 0, 0, nil, nil, nil },
        { 2, "Thrash", "Timmy the Cruel thrashes, attacking 2 additional times.", 1, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Ravenous Claw", "Timmy the Cruel lashes out, inflicting 1000 Physical damage to all enemies in front of him and healing himself for 100% of damage dealt.", 1, 36, 17470, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "When Timmy the Cruel reaches 50% remaining health, he enrages, increasing his damage dealt by 1% and attack speed by 30%.", 1, 2048, 8599, "spell_shadow_unholyfrenzy", nil },
    },
    sections = {
        { 2, "Thrash", "Timmy the Cruel thrashes, attacking 2 additional times.", 0, 0, nil, "ability_ghoulfrenzy", nil },
        { 2, "Ravenous Claw", "Timmy the Cruel lashes out, inflicting 1000 Physical damage to all enemies in front of him and healing himself for 100% of damage dealt.", 0, 36, 17470, "ability_ghoulfrenzy", nil },
        { 2, "Enrage", "When Timmy the Cruel reaches 50% remaining health, he enrages, increasing his damage dealt by 1% and attack speed by 30%.", 0, 2048, 8599, "spell_shadow_unholyfrenzy", nil },
    },
}
J.StratholmeMainGate["Malor the Zealous"] = {
    overview = "Malor the Zealous stuns with |cFF2959D3|Hspell:12734|h[Ground Smash]|h|r and casts |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r.",
    roles = {
        tank = { "Hold Malor's attention." },
        healer = { "Heal through |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Malor the Zealous", "Hold Malor's attention. Heal through |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r. Interrupt |cFF2959D3|Hspell:15245|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Ground Smash", "Commander Malor smashes the ground, inflicting 654.9 Physical damage to all players within 10 yards and stunning them for 3 sec.", 1, 32, 12734, "spell_holy_fistofjustice", nil },
        { 2, "Head Crack", "Commander Malor reduces a player's Stamina by 1% for 20 sec.", 1, 0, nil, "ability_thunderbolt", nil },
        { 2, "Shadow Bolt Volley", "Commander Malor hurls missiles of dark magic, inflicting 877 Shadow damage to all players within 30 yards.", 1, 64, nil, "spell_shadow_shadowbolt", nil },
    },
    sections = {
        { 2, "Ground Smash", "Commander Malor smashes the ground, inflicting 654.9 Physical damage to all players within 10 yards and stunning them for 3 sec.", 0, 32, 12734, "spell_holy_fistofjustice", nil },
        { 2, "Head Crack", "Commander Malor reduces a player's Stamina by 1% for 20 sec.", 0, 0, nil, "ability_thunderbolt", nil },
        { 2, "Shadow Bolt Volley", "Commander Malor hurls missiles of dark magic, inflicting 877 Shadow damage to all players within 30 yards.", 0, 64, nil, "spell_shadow_shadowbolt", nil },
    },
}
J.StratholmeMainGate["Cannon Master Willey"] = {
    overview = "Cannon Master Willey summons Risen Riflemen. The Scarlet Cannons nearby can be fired at them.",
    roles = {
        tank = { "Pick up the Risen Riflemen." },
        healer = { "Heal through |cFF2959D3|Hspell:6660|h[Shoot]|h|r from the Riflemen." },
        dps = { "Use the Scarlet Cannons on groups of Risen Riflemen." },
    },
    overviewTree = {
        { 1, "Cannon Master Willey", "Pick up the Risen Riflemen. Heal through |cFF2959D3|Hspell:6660|h[Shoot]|h|r from the Riflemen. Use the Scarlet Cannons on groups of Risen Riflemen.", 0, 0, nil, nil, nil },
        { 2, "Summon Risen Riflemen", "Willey Hopebreaker calls for Risen Riflemen to assist him in battle every 5 sec.", 1, 32, nil, nil, nil },
        { 1, "Risen Rifleman", "Risen Rifleman aid Willey Hopebreaker in battle, shooting at random players, inflicting Physical damage.", 2, 3, nil, nil, 34481 },
        { 0, "Scarlet Cannon", "The Scarlet Cannons near Willey Hopebreaker can be loaded with cannonballs and fired at the incoming Risen Riflemen.", 1, 32, nil, nil, nil },
        { 2, "Knock Away", "Willey Hopebreaker inflicts 8 Physical damage to his current target, knocking them away.", 1, 0, 10101, "inv_gauntlets_05", nil },
        { 2, "Shoot", "Willey Hopebreaker shoots his current target, inflicting 20 Physical damage.", 1, 0, nil, "ability_marksmanship", nil },
        { 2, "Pummel", "Willey Hopebreaker pummels a random player, inflicting 45 Physical damage and interrupting spellcasting for 5 sec.", 1, 0, nil, "inv_gauntlets_04", nil },
    },
    stages = {
        { "Scarlet Cannon", "The Scarlet Cannons near Willey Hopebreaker can be loaded with cannonballs and fired at the incoming Risen Riflemen.", 0 },
    },
    sections = {
        { 2, "Summon Risen Riflemen", "Willey Hopebreaker calls for Risen Riflemen to assist him in battle every 5 sec.", 0, 32, nil, nil, nil },
        { 1, "Risen Rifleman", "Risen Rifleman aid Willey Hopebreaker in battle, shooting at random players, inflicting Physical damage.", 1, 3, nil, nil, 34481 },
        { 0, "Scarlet Cannon", "The Scarlet Cannons near Willey Hopebreaker can be loaded with cannonballs and fired at the incoming Risen Riflemen.", 0, 32, nil, nil, nil },
        { 2, "Knock Away", "Willey Hopebreaker inflicts 8 Physical damage to his current target, knocking them away.", 0, 0, 10101, "inv_gauntlets_05", nil },
        { 2, "Shoot", "Willey Hopebreaker shoots his current target, inflicting 20 Physical damage.", 0, 0, nil, "ability_marksmanship", nil },
        { 2, "Pummel", "Willey Hopebreaker pummels a random player, inflicting 45 Physical damage and interrupting spellcasting for 5 sec.", 0, 0, nil, "inv_gauntlets_04", nil },
    },
}
J.StratholmeMainGate["Archivist Galford"] = {
    overview = "Archivist Galford casts |cFF2959D3Pyroblast|r and |cFF2959D3|Hspell:17293|h[Burning Winds]|h|r and blasts nearby players with |cFF2959D3|Hspell:17366|h[Fire Nova]|h|r.",
    roles = {
        tank = { "Hold Galford's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:17293|h[Burning Winds]|h|r and heal the target of |cFF2959D3Pyroblast|r." },
        dps = { "Interrupt |cFF2959D3Pyroblast|r." },
    },
    overviewTree = {
        { 1, "Archivist Galford", "Hold Galford's attention. Dispel |cFF2959D3|Hspell:17293|h[Burning Winds]|h|r and heal the target of |cFF2959D3Pyroblast|r. Interrupt |cFF2959D3Pyroblast|r.", 0, 0, nil, nil, nil },
        { 2, "Fire Nova", "Instructor Galford unleashes a fire nova, inflicting 1239.6 Fire damage to all enemies within 10 yards.", 1, 0, 17366, "spell_fire_sealoffire", nil },
        { 2, "Pyroblast", "Instructor Galford inflicts 80 Fire damage to his current target.", 1, 96, nil, nil, nil },
        { 2, "Burning Winds", "Instructor Galford envelopes his current target in burning wind, inflicting 200 Fire damage every 1 sec and stunning them for 8 sec.", 1, 196, 17293, "spell_nature_cyclone", nil },
    },
    sections = {
        { 2, "Fire Nova", "Instructor Galford unleashes a fire nova, inflicting 1239.6 Fire damage to all enemies within 10 yards.", 0, 0, 17366, "spell_fire_sealoffire", nil },
        { 2, "Pyroblast", "Instructor Galford inflicts 80 Fire damage to his current target.", 0, 96, nil, nil, nil },
        { 2, "Burning Winds", "Instructor Galford envelopes his current target in burning wind, inflicting 200 Fire damage every 1 sec and stunning them for 8 sec.", 0, 196, 17293, "spell_nature_cyclone", nil },
    },
}
J.StratholmeMainGate["Balnazzar"] = {
    overview = "Grand Crusader Dathrohan reveals himself as the dreadlord Balnazzar partway through the fight.",
    roles = {
        tank = { "Expect a stronger enemy once Dathrohan becomes Balnazzar." },
        healer = { "Dispel |cFF2959D3|Hspell:12098|h[Sleep]|h|r and |cFF2959D3|Hspell:13704|h[Psychic Scream]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:17405|h[Domination]|h|r and |cFF2959D3|Hspell:15587|h[Mind Blast]|h|r." },
    },
    overviewTree = {
        { 1, "Grand Crusader Dathrohan", "Dathrohan fights as a paladin at first, stunning nearby players with Crusader's Hammer.", 0, 0, nil, nil, 10545 },
        { 2, "Crusader's Hammer", "Grand Crusader Dathrohan stuns nearby players, rendering them unable to move or attack for 4 sec.", 1, 0, 17286, "spell_holy_sealofmight", nil },
        { 1, "Balnazzar", "At 50% health, Dathrohan reveals himself as the dreadlord Balnazzar. Interrupt Domination and Mind Blast, and dispel Sleep and Psychic Scream.", 0, 0, nil, nil, 10691 },
        { 2, "Mind Blast", "Balnazzar inflicts 45 Shadow damage to his current target.", 1, 64, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Shadow Shock", "Balnazzar inflicts 12.5 Shadow damage to all players within 20 yards.", 1, 64, 17399, "spell_shadow_shadowbolt", nil },
        { 2, "Domination", "Balnazzar takes control of a random player for 15 sec.", 1, 96, 17405, "spell_shadow_shadowworddominate", nil },
        { 2, "Sleep", "Balnazzar forces a random player to sleep, stunning them for 4.5 sec or until they take damage.", 1, 192, 12098, "spell_nature_sleep", nil },
        { 2, "Psychic Scream", "Balnazaar lets out a psychic scream, causing all players within 8 yards to become horrified for 6 sec.", 1, 160, 13704, "spell_shadow_psychicscream", nil },
    },
    sections = {
        { 2, "Mind Blast", "Balnazzar inflicts 45 Shadow damage to his current target.", 0, 64, nil, "spell_shadow_unholyfrenzy", nil },
        { 2, "Shadow Shock", "Balnazzar inflicts 12.5 Shadow damage to all players within 20 yards.", 0, 64, 17399, "spell_shadow_shadowbolt", nil },
        { 2, "Domination", "Balnazzar takes control of a random player for 15 sec.", 0, 96, 17405, "spell_shadow_shadowworddominate", nil },
        { 2, "Sleep", "Balnazzar forces a random player to sleep, stunning them for 4.5 sec or until they take damage.", 0, 192, 12098, "spell_nature_sleep", nil },
        { 2, "Psychic Scream", "Balnazaar lets out a psychic scream, causing all players within 8 yards to become horrified for 6 sec.", 0, 160, 13704, "spell_shadow_psychicscream", nil },
    },
}
J.StratholmeMainGate["Skul (Rare)"] = {
    overview = "Skul is a rare skeleton mage who casts |cFF2959D3|Hspell:16799|h[Frostbolt]|h|r and |cFF2959D3|Hspell:15230|h[Arcane Bolt]|h|r.",
    roles = {
        tank = { "Hold Skul's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:15499|h[Frost Shock]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:16799|h[Frostbolt]|h|r." },
    },
    overviewTree = {
        { 1, "Skul (Rare)", "Hold Skul's attention. Dispel |cFF2959D3|Hspell:15499|h[Frost Shock]|h|r. Interrupt |cFF2959D3|Hspell:16799|h[Frostbolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Arcane Bolt", "Skul hurls a magical bolt at a player, inflicting Arcane damage.", 1, 0, 15230, "spell_arcane_starfire", nil },
        { 2, "Frost Shock", "Skul inflicts Frost damage to a player and reduces its movement speed for 8 sec.", 1, 0, 15499, "spell_frost_frostshock", nil },
        { 2, "Frostbolt", "Skul inflicts Frost damage to a player and reduces its movement speed for 4 sec.", 1, 0, 16799, "spell_frost_frostbolt02", nil },
    },
}

J.StratholmeServiceEntrance = J.StratholmeServiceEntrance or {}
J.StratholmeServiceEntrance["Magistrate Barthilas"] = {
    overview = "Magistrate Barthilas |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|rs and enters |cFF2959D3|Hspell:16791|h[Furious Anger]|h|r.",
    roles = {
        tank = { "Use cooldowns as |cFF2959D3|Hspell:16791|h[Furious Anger]|h|r stacks." },
        healer = { "Heal through |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|r." },
        dps = { "Burn Barthilas quickly." },
    },
    overviewTree = {
        { 1, "Magistrate Barthilas", "Use cooldowns as |cFF2959D3|Hspell:16791|h[Furious Anger]|h|r stacks. Heal through |cFF2959D3|Hspell:10887|h[Crowd Pummel]|h|r. Burn Barthilas quickly.", 0, 0, nil, nil, nil },
        { 2, "Crowd Pummel", "Magistrate Barthilas pummels all players within 10 yards, inflicting 10 Physical damage, interrupting spellcasting for 5 sec, and knocking them back.", 1, 0, 10887, "inv_gauntlets_04", nil },
        { 2, "Mighty Charge", "Magistrate Barthilas charges at a random target, inflicting 10 Physical damage and stunning them for 2 sec.", 1, 4, nil, nil, nil },
        { 2, "Furious Anger", "Magistrate Barthilas enrages, increasing Physical damage dealt by 15% and melee attack speed by 4% for 1 min. This effect stacks.", 1, 2080, 16791, "spell_shadow_unholyfrenzy", nil },
        { 2, "Draining Blows", "Magistrate Barthilas's critical strikes drain 250 health from his current target, healing himself for the amount drained.", 1, 0, nil, nil, nil },
    },
    sections = {
        { 2, "Crowd Pummel", "Magistrate Barthilas pummels all players within 10 yards, inflicting 10 Physical damage, interrupting spellcasting for 5 sec, and knocking them back.", 0, 0, 10887, "inv_gauntlets_04", nil },
        { 2, "Mighty Charge", "Magistrate Barthilas charges at a random target, inflicting 10 Physical damage and stunning them for 2 sec.", 0, 4, nil, nil, nil },
        { 2, "Furious Anger", "Magistrate Barthilas enrages, increasing Physical damage dealt by 15% and melee attack speed by 4% for 1 min. This effect stacks.", 0, 2080, 16791, "spell_shadow_unholyfrenzy", nil },
        { 2, "Draining Blows", "Magistrate Barthilas's critical strikes drain 250 health from his current target, healing himself for the amount drained.", 0, 0, nil, nil, nil },
    },
}
J.StratholmeServiceEntrance["Baroness Anastari"] = {
    overview = "Baroness Anastari |cFF2959D3|Hspell:17244|h[Possess]|h|res players, |cFF2959D3|Hspell:12528|h[Silence]|h|rs casters and curses them with |cFF2959D3|Hspell:16867|h[Banshee Curse]|h|r.",
    roles = {
        tank = { "Hold Anastari's attention; she may possess a party member." },
        healer = { "Remove |cFF2959D3|Hspell:16867|h[Banshee Curse]|h|r and dispel |cFF2959D3|Hspell:12528|h[Silence]|h|r." },
        dps = { "Damage Anastari to force her out of |cFF2959D3|Hspell:17244|h[Possess]|h|r.", "Interrupt |cFF2959D3|Hspell:16565|h[Banshee Wail]|h|r." },
    },
    overviewTree = {
        { 1, "Baroness Anastari", "Hold Anastari's attention; she may possess a party member. Remove |cFF2959D3|Hspell:16867|h[Banshee Curse]|h|r and dispel |cFF2959D3|Hspell:12528|h[Silence]|h|r. Damage Anastari to force her out of |cFF2959D3|Hspell:17244|h[Possess]|h|r. Interrupt |cFF2959D3|Hspell:16565|h[Banshee Wail]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Possess", "Baroness Anastari takes control of a random player. Possess increases the target's maximum health by 2000% and damage dealt by 100%, but reduces their healing received by 1% and armor by %. The target is controlled for 2 min or until they have reached 50% remaining health.", 1, 34, 17244, "spell_shadow_charm", nil },
        { 2, "Banshee Wail", "Baroness Anastari wails with anguish, inflicting 877 Shadow damage to her current target.", 1, 68, 16565, "spell_shadow_shadowbolt", nil },
        { 2, "Silence", "Baroness Anastari silences all players within 10 yards, preventing spell casting for 10 sec.", 1, 128, nil, "spell_holy_silence", nil },
        { 2, "Banshee Curse", "Baroness Anastari curses all players within 10 yards, reducing their chance to hit by 10% for 12 sec.", 1, 256, 16867, "spell_nature_drowsy", nil },
    },
    sections = {
        { 2, "Possess", "Baroness Anastari takes control of a random player. Possess increases the target's maximum health by 2000% and damage dealt by 100%, but reduces their healing received by 1% and armor by %. The target is controlled for 2 min or until they have reached 50% remaining health.", 0, 34, 17244, "spell_shadow_charm", nil },
        { 2, "Banshee Wail", "Baroness Anastari wails with anguish, inflicting 877 Shadow damage to her current target.", 0, 68, 16565, "spell_shadow_shadowbolt", nil },
        { 2, "Silence", "Baroness Anastari silences all players within 10 yards, preventing spell casting for 10 sec.", 0, 128, nil, "spell_holy_silence", nil },
        { 2, "Banshee Curse", "Baroness Anastari curses all players within 10 yards, reducing their chance to hit by 10% for 12 sec.", 0, 256, 16867, "spell_nature_drowsy", nil },
    },
}
J.StratholmeServiceEntrance["Nerub'enkan"] = {
    overview = "Nerub'enkan raises Undead Scarabs, poisons players and webs them with |cFF2959D3|Hspell:4962|h[Encasing Webs]|h|r.",
    roles = {
        tank = { "Pick up the Undead Scarabs." },
        healer = { "Cure poison and dispel |cFF2959D3|Hspell:4962|h[Encasing Webs]|h|r." },
        dps = { "Kill the Undead Scarabs quickly." },
    },
    overviewTree = {
        { 1, "Nerub'enkan", "Pick up the Undead Scarabs. Cure poison and dispel |cFF2959D3|Hspell:4962|h[Encasing Webs]|h|r. Kill the Undead Scarabs quickly.", 0, 0, nil, nil, nil },
        { 2, "Raise Undead Scarab", "Nerub'enkan raises scarabs from the dead to aid her in battle.", 1, 1, 17235, "spell_shadow_contagion", nil },
        { 1, "Undead Scarab", "Undead Scarabs aid Nerub'enkan in battle, poisoning their targets.", 2, 2, nil, nil, 10031 },
        { 2, "Poison", "Undead Scarab's melee attacks have a chance to poison their current target, inflicting 140.3 Nature damage every 3 sec for 30 sec.", 3, 512, nil, "spell_nature_corrosivebreath", nil },
        { 2, "Crypt Scarabs", "Nerub'enkan sends scarabs at up to 3 players, inflicting 10 Physical damage.", 1, 4, nil, nil, nil },
        { 2, "Pierce Armor", "Nerub'enkan pierces her current target, reducing their armor by 50% for 20 sec.", 1, 0, 6016, "spell_shadow_vampiricaura", nil },
        { 2, "Encasing Webs", "Nerub'enkan encases a player in webs, immobilizing them and increasing the time between their melee attacks by 100% for 6 sec.", 1, 128, 4962, "spell_nature_earthbind", nil },
    },
    sections = {
        { 2, "Raise Undead Scarab", "Nerub'enkan raises scarabs from the dead to aid her in battle.", 0, 1, 17235, "spell_shadow_contagion", nil },
        { 1, "Undead Scarab", "Undead Scarabs aid Nerub'enkan in battle, poisoning their targets.", 1, 2, nil, nil, 10031 },
        { 2, "Poison", "Undead Scarab's melee attacks have a chance to poison their current target, inflicting 140.3 Nature damage every 3 sec for 30 sec.", 2, 512, nil, "spell_nature_corrosivebreath", nil },
        { 2, "Crypt Scarabs", "Nerub'enkan sends scarabs at up to 3 players, inflicting 10 Physical damage.", 0, 4, nil, nil, nil },
        { 2, "Pierce Armor", "Nerub'enkan pierces her current target, reducing their armor by 50% for 20 sec.", 0, 0, 6016, "spell_shadow_vampiricaura", nil },
        { 2, "Encasing Webs", "Nerub'enkan encases a player in webs, immobilizing them and increasing the time between their melee attacks by 100% for 6 sec.", 0, 128, 4962, "spell_nature_earthbind", nil },
    },
}
J.StratholmeServiceEntrance["Maleki the Pallid"] = {
    overview = "Maleki the Pallid traps players in |cFF2959D3|Hspell:16869|h[Ice Tomb]|h|r, drains their life with |cFF2959D3|Hspell:17620|h[Drain Life]|h|r and casts |cFF2959D3|Hspell:13322|h[Frostbolt]|h|r.",
    roles = {
        tank = { "Hold Maleki's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:16869|h[Ice Tomb]|h|r and |cFF2959D3|Hspell:17620|h[Drain Life]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:13322|h[Frostbolt]|h|r and |cFF2959D3|Hspell:17620|h[Drain Life]|h|r." },
    },
    overviewTree = {
        { 1, "Maleki the Pallid", "Hold Maleki's attention. Dispel |cFF2959D3|Hspell:16869|h[Ice Tomb]|h|r and |cFF2959D3|Hspell:17620|h[Drain Life]|h|r. Interrupt |cFF2959D3|Hspell:13322|h[Frostbolt]|h|r and |cFF2959D3|Hspell:17620|h[Drain Life]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Drain Life", "Maleki the Pallid drains life from his current target, inflicting 48 Shadow damage every 1 sec for 5 sec and healing himself for 100% of the amount of damage inflicted.", 1, 192, 17620, "spell_shadow_lifedrain02", nil },
        { 2, "Frost Armor", "Maleki the Pallid encases himself in a layer of Frost that reduces his Physical damage taken by 12%. Melee attackers become Chilled, slowing their movement speed by 30% and reducing their haste by 25%.", 1, 0, nil, "spell_frost_frostarmor02", nil },
        { 2, "Ice Tomb", "Maleki the Pallid entombs his current target in ice, stunning them for 10 sec.", 1, 224, 16869, "spell_frost_glacier", nil },
        { 2, "Frostbolt", "Maleki the Pallid inflicts 327.4 Frost damage to his current target, reducing their movement speed by 50% for 4 sec.", 1, 192, 13322, "spell_frost_frostbolt02", nil },
    },
    sections = {
        { 2, "Drain Life", "Maleki the Pallid drains life from his current target, inflicting 48 Shadow damage every 1 sec for 5 sec and healing himself for 100% of the amount of damage inflicted.", 0, 192, 17620, "spell_shadow_lifedrain02", nil },
        { 2, "Frost Armor", "Maleki the Pallid encases himself in a layer of Frost that reduces his Physical damage taken by 12%. Melee attackers become Chilled, slowing their movement speed by 30% and reducing their haste by 25%.", 0, 0, nil, "spell_frost_frostarmor02", nil },
        { 2, "Ice Tomb", "Maleki the Pallid entombs his current target in ice, stunning them for 10 sec.", 0, 224, 16869, "spell_frost_glacier", nil },
        { 2, "Frostbolt", "Maleki the Pallid inflicts 327.4 Frost damage to his current target, reducing their movement speed by 50% for 4 sec.", 0, 192, 13322, "spell_frost_frostbolt02", nil },
    },
}
J.StratholmeServiceEntrance["Ramstein the Gorger"] = {
    overview = "Ramstein the Gorger |cFF2959D3|Hspell:17307|h[Knockout]|h|rs his target and |cFF2959D3|Hspell:5568|h[Trample]|h|rs nearby players.",
    roles = {
        tank = { "|cFF2959D3|Hspell:17307|h[Knockout]|h|r stuns you and lowers threat; use a cooldown and be ready to taunt." },
        healer = { "Heal through |cFF2959D3|Hspell:5568|h[Trample]|h|r on melee players." },
        dps = { "Watch your threat after |cFF2959D3|Hspell:17307|h[Knockout]|h|r." },
    },
    overviewTree = {
        { 1, "Ramstein the Gorger", "|cFF2959D3|Hspell:17307|h[Knockout]|h|r stuns you and lowers threat; use a cooldown and be ready to taunt. Heal through |cFF2959D3|Hspell:5568|h[Trample]|h|r on melee players. Watch your threat after |cFF2959D3|Hspell:17307|h[Knockout]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Knockout", "Ramstein the Gorger inflicts 300 Physical damage to his current target, knocking them back, reducing their threat by half, and stunning them for 6 sec.", 1, 33, 17307, "inv_gauntlets_05", nil },
        { 2, "Trample", "Ramstein the Gorger inflicts 8 Physical damage to all players within 10 yards.", 1, 0, 5568, "spell_nature_natureswrath", nil },
        { 2, "Flurry", "Ramstein the Gorger increases his attack speed by 30% for his next 3 attacks after landing a critical strike.", 1, 0, 17687, "ability_ghoulfrenzy", nil },
    },
    sections = {
        { 2, "Knockout", "Ramstein the Gorger inflicts 300 Physical damage to his current target, knocking them back, reducing their threat by half, and stunning them for 6 sec.", 0, 33, 17307, "inv_gauntlets_05", nil },
        { 2, "Trample", "Ramstein the Gorger inflicts 8 Physical damage to all players within 10 yards.", 0, 0, 5568, "spell_nature_natureswrath", nil },
        { 2, "Flurry", "Ramstein the Gorger increases his attack speed by 30% for his next 3 attacks after landing a critical strike.", 0, 0, 17687, "ability_ghoulfrenzy", nil },
    },
}
J.StratholmeServiceEntrance["Baron Rivendare"] = {
    overview = "Baron Rivendare raises skeletons with |cFF2959D3|Hspell:1303266|h[Raise Dead]|h|r and sacrifices them with |cFF2959D3Death Pact|r to heal himself.",
    roles = {
        tank = { "Pick up the Mindless Skeletons." },
        healer = { "Heal through |cFF2959D3|Hspell:17467|h[Unholy Aura]|h|r damage on the whole group." },
        dps = { "Kill the Mindless Skeletons before |cFF2959D3Death Pact|r.", "Interrupt |cFF2959D3|Hspell:17393|h[Shadow Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Baron Rivendare", "Pick up the Mindless Skeletons. Heal through |cFF2959D3|Hspell:17467|h[Unholy Aura]|h|r damage on the whole group. Kill the Mindless Skeletons before |cFF2959D3Death Pact|r. Interrupt |cFF2959D3|Hspell:17393|h[Shadow Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Raise Dead", "Lord Aurius Rivendare raises 6 Mindless Skeletons to fight for him in battle.", 1, 1, nil, "spell_shadow_raisedead", nil },
        { 1, "Mindless Skeleton", "Mindless Skeletons aid Lord Aurius Rivendare in battle.", 2, 2, nil, nil, 9784 },
        { 2, "Death Pact", "Lord Aurius Rivendare sacrifices any Mindless Skeletons remaining after 12 sec, healing himself for their remaining health.", 2, 32, nil, nil, nil },
        { 2, "Unholy Aura", "Lord Aurius Rivendare's unholy aura inflicts 150 Shadow damage every 2 sec to all players within 30 yards.", 1, 4, 17467, "spell_shadow_unholystrength", nil },
        { 2, "Shadow Bolt", "Lord Aurius Rivendare hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 1, 64, 17393, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bomb", "Lord Aurius Rivendare hurls a large bolt of dark magic at a player, inflicting 1976.3 Shadow damage.", 1, 96, nil, nil, nil },
        { 2, "Mortal Strike", "Lord Aurius Rivendare strikes his current target, inflicting 200 Physical damage and reducing the effectiveness of any healing by 50% for 5 sec.", 1, 4, 16856, "ability_warrior_savageblow", nil },
        { 2, "Cleave", "Lord Aurius Rivendare cleaves his current target, inflicting Physical damage to them and their closest ally.", 1, 0, 15496, "ability_warrior_cleave", nil },
    },
    sections = {
        { 2, "Raise Dead", "Lord Aurius Rivendare raises 6 Mindless Skeletons to fight for him in battle.", 0, 1, nil, "spell_shadow_raisedead", nil },
        { 1, "Mindless Skeleton", "Mindless Skeletons aid Lord Aurius Rivendare in battle.", 1, 2, nil, nil, 9784 },
        { 2, "Death Pact", "Lord Aurius Rivendare sacrifices any Mindless Skeletons remaining after 12 sec, healing himself for their remaining health.", 1, 32, nil, nil, nil },
        { 2, "Unholy Aura", "Lord Aurius Rivendare's unholy aura inflicts 150 Shadow damage every 2 sec to all players within 30 yards.", 0, 4, 17467, "spell_shadow_unholystrength", nil },
        { 2, "Shadow Bolt", "Lord Aurius Rivendare hurls a bolt of dark magic at a player, inflicting 877 Shadow damage.", 0, 64, 17393, "spell_shadow_shadowbolt", nil },
        { 2, "Shadow Bomb", "Lord Aurius Rivendare hurls a large bolt of dark magic at a player, inflicting 1976.3 Shadow damage.", 0, 96, nil, nil, nil },
        { 2, "Mortal Strike", "Lord Aurius Rivendare strikes his current target, inflicting 200 Physical damage and reducing the effectiveness of any healing by 50% for 5 sec.", 0, 4, 16856, "ability_warrior_savageblow", nil },
        { 2, "Cleave", "Lord Aurius Rivendare cleaves his current target, inflicting Physical damage to them and their closest ally.", 0, 0, 15496, "ability_warrior_cleave", nil },
    },
}
J.StratholmeServiceEntrance["Stonespine (Rare)"] = {
    overview = "Stonespine is a rare gargoyle who bleeds players with |cFF2959D3|Hspell:14331|h[Vicious Rend]|h|r.",
    roles = {
        tank = { "Hold Stonespine's attention." },
        healer = { "Heal through |cFF2959D3|Hspell:14331|h[Vicious Rend]|h|r." },
        dps = { "Attack from behind Stonespine." },
    },
    overviewTree = {
        { 1, "Stonespine (Rare)", "Hold Stonespine's attention. Heal through |cFF2959D3|Hspell:14331|h[Vicious Rend]|h|r. Attack from behind Stonespine.", 0, 0, nil, nil, nil },
        { 2, "Vicious Rend", "Stonespine inflicts Physical damage to a player every 3 sec. for 15 sec.", 1, 0, 14331, "ability_gouge", nil },
    },
}

J.Scholomance = J.Scholomance or {}
J.Scholomance["Blood Steward of Kirtonos"] = {
    overview = "The Blood Steward of Kirtonos stuns players with |cFF2959D3|Hspell:3609|h[Paralyzing Poison]|h|r and curses them.",
    roles = {
        tank = { "Hold the Steward's attention." },
        healer = { "Cure |cFF2959D3|Hspell:3609|h[Paralyzing Poison]|h|r and remove |cFF2959D3|Hspell:11708|h[Curse of Weakness]|h|r." },
        dps = { "Burn the Steward quickly." },
    },
    overviewTree = {
        { 1, "Blood Steward of Kirtonos", "Hold the Steward's attention. Cure |cFF2959D3|Hspell:3609|h[Paralyzing Poison]|h|r and remove |cFF2959D3|Hspell:11708|h[Curse of Weakness]|h|r. Burn the Steward quickly.", 0, 0, nil, nil, nil },
        { 2, "Paralyzing Poison", "Blood Steward of Kirtonos stuns a player, rendering it unable to move or attack for 8 sec.", 1, 0, 3609, "ability_poisonsting", nil },
        { 2, "Curse of Impotence", "Decreases the Magical damage dealt by the target by 1 for 2 min.", 1, 0, 22371, "spell_nature_drowsy", nil },
        { 2, "Curse of Weakness", "Physical damage caused by the target is reduced by 37 for 2 min. Only one Curse per Warlock can be active on any one target.", 1, 0, 11708, "spell_shadow_curseofmannoroth", nil },
    },
}
J.Scholomance["Kirtonos the Herald"] = {
    overview = "Kirtonos the Herald switches between bat and human forms, |cFF2959D3|Hspell:18144|h[Swoop]|h|rs and mind controls players.",
    roles = {
        tank = { "Hold Kirtonos's attention through each form change." },
        healer = { "Remove |cFF2959D3|Hspell:12889|h[Curse of Tongues]|h|r and dispel |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:17228|h[Shadow Bolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Kirtonos the Herald", "Hold Kirtonos's attention through each form change. Remove |cFF2959D3|Hspell:12889|h[Curse of Tongues]|h|r and dispel |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r. Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:17228|h[Shadow Bolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Curse of Tongues", "Kirtonos the Herald forces nearby players to speak in Demonic, reducing their casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target.", 1, 0, 12889, "spell_shadow_curseoftounges", nil },
        { 2, "Disarm", "Kirtonos the Herald disarms a player, forcing them to stop wielding its weapon for 10 sec.", 1, 0, 8379, "ability_warrior_disarm", nil },
        { 2, "Dominate Mind", "Kirtonos the Herald takes control of a humanoid player up to level 25 for 15 sec.", 1, 0, 14515, "spell_shadow_shadowworddominate", nil },
        { 2, "Pierce Armor", "Kirtonos the Herald reduces a player's armor by 50% for 20 sec.", 1, 0, 6016, "spell_shadow_vampiricaura", nil },
        { 2, "Shadow Bolt Volley", "Kirtonos the Herald hurls missiles of dark magic, inflicting Shadow damage to nearby players.", 1, 0, 17228, "spell_shadow_shadowbolt", nil },
        { 2, "Swoop", "Kirtonos the Herald inflicts normal damage plus 54 to players in a cone in front of him, stunning them for 2 sec.", 1, 0, 18144, "ability_warrior_cleave", nil },
        { 2, "Wing Flap", "Kirtonos the Herald strikes players in a cone in front of him, knocking them back.", 1, 0, 12882, "spell_nature_earthbind", nil },
    },
}
J.Scholomance["Jandice Barov"] = {
    overview = "Jandice Barov |cFF2959D3Summon Illusion|rs of herself and |cFF2959D3|Hspell:8994|h[Banish]|h|res players.",
    roles = {
        tank = { "Find the real Jandice after |cFF2959D3|Hspell:17773|h[Summon Illusions]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:16098|h[Curse of Blood]|h|r." },
        dps = { "Use area attacks to clear the illusions quickly." },
    },
    overviewTree = {
        { 1, "Jandice Barov", "Find the real Jandice after |cFF2959D3|Hspell:17773|h[Summon Illusions]|h|r. Remove |cFF2959D3|Hspell:16098|h[Curse of Blood]|h|r. Use area attacks to clear the illusions quickly.", 0, 0, nil, nil, nil },
        { 2, "Summon Illusions", "Jandice Barov summons 15 illusions to aid her in combat and distract the player. Illusions last 30 sec.", 1, 0, 17773, "spell_shadow_auraofdarkness", nil },
        { 2, "Curse of Blood", "Jandice Barov increases the Physical damage taken by nearby players by 2 for 10 min.", 1, 0, 16098, "spell_shadow_ritualofsacrifice", nil },
        { 2, "Banish", "Jandice Barov banishes a player, preventing all action but making them invulnerable for up to 15 sec. Only one target can be banished at a time.", 1, 0, 8994, "spell_shadow_cripple", nil },
    },
}
J.Scholomance["Rattlegore"] = {
    overview = "Rattlegore throws players with |cFF2959D3|Hspell:10101|h[Knock Away]|h|r and stuns with |cFF2959D3|Hspell:11876|h[War Stomp]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you far." },
        healer = { "Heal through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r." },
        dps = { "Ranged attackers stay out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range." },
    },
    overviewTree = {
        { 1, "Rattlegore", "Fight with your back to a wall so |cFF2959D3|Hspell:10101|h[Knock Away]|h|r does not throw you far. Heal through |cFF2959D3|Hspell:11876|h[War Stomp]|h|r. Ranged attackers stay out of |cFF2959D3|Hspell:11876|h[War Stomp]|h|r range.", 0, 0, nil, nil, nil },
        { 2, "Knock Away", "Rattlegore inflicts normal damage plus 30 to a player and knocks it back.", 1, 0, 10101, "inv_gauntlets_05", nil },
        { 2, "War Stomp", "Rattlegore inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec.", 1, 0, 11876, "ability_bullrush", nil },
        { 2, "Strike", "Rattlegore strikes at a player, inflicting increased melee damage.", 1, 0, 18368, "ability_rogue_ambush", nil },
    },
}
J.Scholomance["Marduk Blackpool"] = {
    overview = "Marduk Blackpool |cFF2959D3|Hspell:11609|h[Cleave]|h|rs, shields himself with |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r and damages the group with |cFF2959D3|Hspell:17695|h[Defiling Aura]|h|r.",
    roles = {
        tank = { "Face Marduk away from the group." },
        healer = { "Heal through |cFF2959D3|Hspell:17695|h[Defiling Aura]|h|r." },
        dps = { "Dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r." },
    },
    overviewTree = {
        { 1, "Marduk Blackpool", "Face Marduk away from the group. Heal through |cFF2959D3|Hspell:17695|h[Defiling Aura]|h|r. Dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Cleave", "Marduk Blackpool makes a sweeping attack that inflicts weapon damage plus 32 to the target and a second nearby player.", 1, 0, 11609, "ability_warrior_cleave", nil },
        { 2, "Defiling Aura", "Marduk Blackpool surrounds himself with an aura that periodically reduces the Shadow resistance of nearby players by 100. The aura lasts until cancelled.", 1, 0, 17695, "spell_shadow_unholystrength", nil },
        { 2, "Shadow Shield", "Marduk Blackpool surrounds himself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers.", 1, 0, 12040, "spell_shadow_antishadow", nil },
    },
}
J.Scholomance["Vectus"] = {
    overview = "Vectus casts |cFF2959D3|Hspell:13021|h[Blast Wave]|h|r and |cFF2959D3|Hspell:10216|h[Flamestrike]|h|r.",
    roles = {
        tank = { "Hold Vectus's attention." },
        healer = { "Heal through |cFF2959D3|Hspell:13021|h[Blast Wave]|h|r and |cFF2959D3|Hspell:10216|h[Flamestrike]|h|r." },
        dps = { "Move out of |cFF2959D3|Hspell:10216|h[Flamestrike]|h|r." },
    },
    overviewTree = {
        { 1, "Vectus", "Hold Vectus's attention. Heal through |cFF2959D3|Hspell:13021|h[Blast Wave]|h|r and |cFF2959D3|Hspell:10216|h[Flamestrike]|h|r. Move out of |cFF2959D3|Hspell:10216|h[Flamestrike]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Blast Wave", "A wave of flame radiates outward from himself, damaging all players caught within the blast for 464 to 545 Fire damage, and Dazing them for 50% reduced movement speed for 6 sec.", 1, 0, 13021, "spell_holy_excorcism_02", nil },
        { 2, "Flamestrike", "Vectus calls down a pillar of fire, burning all players within the area for 384 to 468 Fire damage and an additional 332 Fire damage over 8 sec. Only one Flamestrike can be active per Mage at a time.", 1, 0, 10216, "spell_fire_selfdestruct", nil },
    },
}
J.Scholomance["Ras Frostwhisper"] = {
    overview = "Ras Frostwhisper |cFF2959D3|Hspell:18763|h[Freeze]|h|rs and |cFF2959D3|Hspell:12096|h[Fear]|h|rs players and casts |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r and |cFF2959D3|Hspell:18099|h[Chill Nova]|h|r.",
    roles = {
        tank = { "Fight with your back to a wall so |cFF2959D3|Hspell:11130|h[Knock Away]|h|r does not throw you far." },
        healer = { "Dispel |cFF2959D3|Hspell:18763|h[Freeze]|h|r and |cFF2959D3|Hspell:12096|h[Fear]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Ras Frostwhisper", "Fight with your back to a wall so |cFF2959D3|Hspell:11130|h[Knock Away]|h|r does not throw you far. Dispel |cFF2959D3|Hspell:18763|h[Freeze]|h|r and |cFF2959D3|Hspell:12096|h[Fear]|h|r. Interrupt |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Fear", "Ras Frostwhisper strikes fear in a player, causing them to flee in terror for up to 8 sec. Only 1 target can be feared at a time.", 1, 0, 12096, "spell_shadow_possession", nil },
        { 2, "Chill Nova", "Ras Frostwhisper blasts nearby players for Frost damage, knocking them back and reducing their movement speed for up to 10 sec.", 1, 0, 18099, "spell_frost_frostnova", nil },
        { 2, "Frost Armor", "Ras Frostwhisper encases himself in a layer of frost that lasts 30 min. The thick ice increases armor by 12, slows melee attackers' movement to 40%, and increases the time between their attacks by 100%.", 1, 0, 18100, "spell_frost_frostarmor02", nil },
        { 2, "Frostbolt Volley", "Ras Frostwhisper inflicts 1321 to 1403 Frost damage to nearby players, reducing their movement speed by 50% for 8 sec.", 1, 0, 8398, "spell_frost_frostbolt02", nil },
        { 2, "Freeze", "Ras Frostwhisper stuns a player and inflicts Frost damage every 3 sec. for 15 sec.", 1, 0, 18763, "spell_frost_glacier", nil },
        { 2, "Knock Away", "Ras Frostwhisper inflicts normal damage plus 30 to nearby players and knocks them back.", 1, 0, 11130, "inv_gauntlets_05", nil },
    },
}
J.Scholomance["Kormok"] = {
    overview = "Kormok summons Bone Mages and Bone Minions and shields himself with |cFF2959D3|Hspell:27688|h[Bone Shield]|h|r.",
    roles = {
        tank = { "Pick up the Bone Minions." },
        healer = { "Heal through the Bone Mages' spells." },
        dps = { "Kill the Bone Mages first." },
    },
    overviewTree = {
        { 1, "Kormok", "Pick up the Bone Minions. Heal through the Bone Mages' spells. Kill the Bone Mages first.", 0, 0, nil, nil, nil },
        { 2, "Summon Bone Mages", "", 1, 0, 27695, "spell_shadow_raisedead", nil },
        { 2, "Summon Bone Minions", "", 1, 0, 27687, "spell_shadow_raisedead", nil },
        { 2, "Bone Shield", "", 1, 0, 27688, "spell_shadow_callofbone", nil },
        { 2, "Enrage", "Kormok increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min.", 1, 0, 8269, "spell_shadow_unholyfrenzy", nil },
    },
}
J.Scholomance["Instructor Malicia"] = {
    overview = "Instructor Malicia heals herself and casts |cFF2959D3|Hspell:18376|h[Corruption]|h|r and |cFF2959D3|Hspell:13747|h[Slow]|h|r.",
    roles = {
        tank = { "Hold Malicia's attention." },
        healer = { "Dispel |cFF2959D3|Hspell:13747|h[Slow]|h|r and |cFF2959D3|Hspell:18376|h[Corruption]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:6064|h[Heal]|h|r and dispel |cFF2959D3|Hspell:8362|h[Renew]|h|r." },
    },
    overviewTree = {
        { 1, "Instructor Malicia", "Hold Malicia's attention. Dispel |cFF2959D3|Hspell:13747|h[Slow]|h|r and |cFF2959D3|Hspell:18376|h[Corruption]|h|r. Interrupt |cFF2959D3|Hspell:6064|h[Heal]|h|r and dispel |cFF2959D3|Hspell:8362|h[Renew]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Slow", "Instructor Malicia increases the time between nearby players' attacks by 54% and slows their movement by 60% for 10 sec.", 1, 0, 13747, "spell_nature_slow", nil },
        { 2, "Corruption", "Instructor Malicia corrupts nearby players, inflicting Shadow damage every 3 sec. for 24 sec.", 1, 0, 18376, "spell_shadow_abominationexplosion", nil },
        { 2, "Renew", "Instructor Malicia heals an ally for 5 damage every 3 sec. for 20 sec.", 1, 0, 8362, "spell_holy_renew", nil },
        { 2, "Heal", "Heal their target for 634 to 713.", 1, 0, 6064, "spell_holy_heal02", nil },
        { 2, "Call of the Grave", "Instructor Malicia inflicts 10 Shadow damage to a player after 60 sec.", 1, 0, 5137, "spell_shadow_chilltouch", nil },
    },
}
J.Scholomance["Doctor Theolen Krastinov"] = {
    overview = "Doctor Theolen Krastinov |cFF2959D3|Hspell:8269|h[Enrage]|h|rs, bleeds his target with |cFF2959D3|Hspell:11574|h[Rend]|h|r and throws them with |cFF2959D3|Hspell:11130|h[Knock Away]|h|r.",
    roles = {
        tank = { "Use a cooldown when Krastinov |cFF2959D3|Hspell:8269|h[Enrage]|h|rs." },
        healer = { "Heal through |cFF2959D3|Hspell:11574|h[Rend]|h|r." },
        dps = { "Burn Krastinov once he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs." },
    },
    overviewTree = {
        { 1, "Doctor Theolen Krastinov", "Use a cooldown when Krastinov |cFF2959D3|Hspell:8269|h[Enrage]|h|rs. Heal through |cFF2959D3|Hspell:11574|h[Rend]|h|r. Burn Krastinov once he |cFF2959D3|Hspell:8269|h[Enrage]|h|rs.", 0, 0, nil, nil, nil },
        { 2, "Enrage", "Doctor Theolen Krastinov increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min.", 1, 0, 8269, "spell_shadow_unholyfrenzy", nil },
        { 2, "Rend", "Wounds the target causing them to bleed for 147 damage over 21 sec.", 1, 0, 11574, "ability_gouge", nil },
        { 2, "Knock Away", "Doctor Theolen Krastinov inflicts normal damage plus 30 to nearby players and knocks them back.", 1, 0, 11130, "inv_gauntlets_05", nil },
    },
}
J.Scholomance["Lorekeeper Polkelt"] = {
    overview = "Lorekeeper Polkelt spreads |cFF2959D3|Hspell:18149|h[Volatile Infection]|h|r, |cFF2959D3|Hspell:8245|h[Corrosive Acid]|h|r and |cFF2959D3|Hspell:5413|h[Noxious Catalyst]|h|r.",
    roles = {
        tank = { "Hold Polkelt's attention." },
        healer = { "Cure disease from |cFF2959D3|Hspell:18149|h[Volatile Infection]|h|r." },
        dps = { "Spread out to limit |cFF2959D3|Hspell:18149|h[Volatile Infection]|h|r." },
    },
    overviewTree = {
        { 1, "Lorekeeper Polkelt", "Hold Polkelt's attention. Cure disease from |cFF2959D3|Hspell:18149|h[Volatile Infection]|h|r. Spread out to limit |cFF2959D3|Hspell:18149|h[Volatile Infection]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Volatile Infection", "Infects a player for 2 min., causing them to inflict 9 Nature damage to its nearby allies every 15 sec.", 1, 0, 18149, "spell_holy_harmundeadaura", nil },
        { 2, "Corrosive Acid", "Lorekeeper Polkelt reduces the armor of nearby players by 16 for 5 min.", 1, 0, 8245, "spell_nature_acid_01", nil },
        { 2, "Noxious Catalyst", "Lorekeeper Polkelt reduces a player's Nature resistance by 3 for 2 min.", 1, 0, 5413, "spell_holy_harmundeadaura", nil },
    },
}
J.Scholomance["The Ravenian"] = {
    overview = "The Ravenian |cFF2959D3|Hspell:15550|h[Trample]|h|rs, cleaves with |cFF2959D3|Hspell:17963|h[Sundering Cleave]|h|r and throws players with |cFF2959D3|Hspell:11130|h[Knock Away]|h|r.",
    roles = {
        tank = { "Face The Ravenian away from the group." },
        healer = { "Heal through |cFF2959D3|Hspell:15550|h[Trample]|h|r." },
        dps = { "Stay behind The Ravenian." },
    },
    overviewTree = {
        { 1, "The Ravenian", "Face The Ravenian away from the group. Heal through |cFF2959D3|Hspell:15550|h[Trample]|h|r. Stay behind The Ravenian.", 0, 0, nil, nil, nil },
        { 2, "Trample", "The Ravenian inflicts Physical damage to nearby players.", 1, 0, 15550, "spell_nature_natureswrath", nil },
        { 2, "Sundering Cleave", "The Ravenian hacks at the armor of a player and its nearby allies, affecting up to 3 targets. A target's armor is reduced by 24 per Sunder Armor. Can be applied up to 5 times. Lasts 30 sec.", 1, 0, 17963, "ability_warrior_sunder", nil },
        { 2, "Knock Away", "The Ravenian inflicts normal damage plus 30 to nearby players and knocks them back.", 1, 0, 11130, "inv_gauntlets_05", nil },
        { 2, "Cleave", "The Ravenian makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player.", 1, 0, 20569, "ability_warrior_cleave", nil },
    },
}
J.Scholomance["Lord Alexei Barov"] = {
    overview = "Lord Alexei Barov curses players with |cFF2959D3|Hspell:17820|h[Veil of Shadow]|h|r and damages the group with |cFF2959D3|Hspell:17467|h[Unholy Aura]|h|r.",
    roles = {
        tank = { "Hold Alexei's attention." },
        healer = { "Remove |cFF2959D3|Hspell:17820|h[Veil of Shadow]|h|r and heal through |cFF2959D3|Hspell:17467|h[Unholy Aura]|h|r." },
        dps = { "Dispel |cFF2959D3|Hspell:25309|h[Immolate]|h|r." },
    },
    overviewTree = {
        { 1, "Lord Alexei Barov", "Hold Alexei's attention. Remove |cFF2959D3|Hspell:17820|h[Veil of Shadow]|h|r and heal through |cFF2959D3|Hspell:17467|h[Unholy Aura]|h|r. Dispel |cFF2959D3|Hspell:25309|h[Immolate]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Veil of Shadow", "Lord Alexei Barov reduces healing effects for nearby players by 75% for 15 sec.", 1, 0, 17820, "spell_shadow_gathershadows", nil },
        { 2, "Unholy Aura", "Lord Alexei Barov causes himself to automatically inflict 150 Shadow damage every 2 sec. to nearby players. The aura lasts until cancelled.", 1, 0, 17467, "spell_shadow_unholystrength", nil },
        { 2, "Immolate", "Lord Alexei Barov burns the player for 170 Fire damage and then an additional 275 Fire damage over 15 sec.", 1, 0, 25309, "spell_fire_immolation", nil },
    },
}
J.Scholomance["Lady Illucia Barov"] = {
    overview = "Lady Illucia Barov mind controls players with |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r, fears them and |cFF2959D3|Hspell:12528|h[Silence]|h|rs casters.",
    roles = {
        tank = { "Hold Illucia's attention and taunt her back after |cFF2959D3|Hspell:12542|h[Fear]|h|r." },
        healer = { "Remove |cFF2959D3|Hspell:18671|h[Curse of Agony]|h|r and dispel |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:17289|h[Shadow Shock]|h|r." },
    },
    overviewTree = {
        { 1, "Lady Illucia Barov", "Hold Illucia's attention and taunt her back after |cFF2959D3|Hspell:12542|h[Fear]|h|r. Remove |cFF2959D3|Hspell:18671|h[Curse of Agony]|h|r and dispel |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r. Interrupt |cFF2959D3|Hspell:14515|h[Dominate Mind]|h|r and |cFF2959D3|Hspell:17289|h[Shadow Shock]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Dominate Mind", "Lady Illucia Barov takes control of a humanoid player up to level 25 for 15 sec.", 1, 0, 14515, "spell_shadow_shadowworddominate", nil },
        { 2, "Fear", "Lady Illucia Barov strikes fear in a player, causing them to flee in terror for 4 sec. Only 1 target can be feared at a time.", 1, 0, 12542, "spell_shadow_possession", nil },
        { 2, "Silence", "Lady Illucia Barov silences nearby players, preventing them from casting spells for 10 sec.", 1, 0, 12528, "spell_holy_silence", nil },
        { 2, "Curse of Agony", "Lady Illucia Barov curses nearby players with agony, inflicting Shadow damage every 3 sec. for 30 sec. Only one curse per warlock can be active on any one target.", 1, 0, 18671, "spell_shadow_curseofsargeras", nil },
        { 2, "Shadow Shock", "Lady Illucia Barov instantly lashes a player with dark magic, inflicting Shadow damage.", 1, 0, 17289, "spell_shadow_shadowbolt", nil },
    },
}
J.Scholomance["Darkmaster Gandling"] = {
    overview = "Darkmaster Gandling teleports players into nearby rooms with |cFF2959D3|Hspell:17950|h[Shadow Portal]|h|r, where undead attack them.",
    roles = {
        tank = { "Hold Gandling's attention; return quickly if you are teleported." },
        healer = { "Remove |cFF2959D3|Hspell:18702|h[Curse of the Darkmaster]|h|r and heal players fighting alone in the side rooms." },
        dps = { "Dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r and interrupt |cFF2959D3|Hspell:25346|h[Arcane Missiles]|h|r." },
    },
    overviewTree = {
        { 1, "Darkmaster Gandling", "Hold Gandling's attention; return quickly if you are teleported. Remove |cFF2959D3|Hspell:18702|h[Curse of the Darkmaster]|h|r and heal players fighting alone in the side rooms. Dispel |cFF2959D3|Hspell:12040|h[Shadow Shield]|h|r and interrupt |cFF2959D3|Hspell:25346|h[Arcane Missiles]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Shadow Portal", "Darkmaster Gandling teleports a player to one of 6 locations within Scholomance.", 1, 0, 17950, "spell_shadow_sealofkings", nil },
        { 2, "Curse of the Darkmaster", "Darkmaster Gandling reduces a player's Strength by 50 and Stamina by 50 for 1 min.", 1, 0, 18702, "spell_shadow_antishadow", nil },
        { 2, "Shadow Shield", "Darkmaster Gandling surrounds himself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers.", 1, 0, 12040, "spell_shadow_antishadow", nil },
        { 2, "Arcane Missiles", "Launches an Arcane Missile at the player, causing 213 Arcane damage.", 1, 0, 25346, "spell_nature_starfall", nil },
    },
}

J.BlackmawHold = J.BlackmawHold or {}
J.BlackmawHold["Withermaw"] = {
    overview = "Withermaw is a great bear rotting from the corruption in Blackmaw Hold. It may leave pools of lava behind it.",
    roles = {
        tank = { "Move Withermaw out of any pools it leaves on the ground." },
        healer = { "Stay out of the lava pools and keep the tank healed." },
        dps = { "Move out of the lava pools quickly." },
    },
    overviewTree = {
        { 1, "Withermaw", "Move Withermaw out of any pools it leaves on the ground. Stay out of the lava pools and keep the tank healed. Move out of the lava pools quickly.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Impaan the Imprisoner"] = {
    overview = "Impaan the Imprisoner is a demon who keeps the hold's captives. His abilities are not yet recorded.",
    roles = {
        tank = { "Hold Impaan's attention and face him away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Impaan." },
    },
    overviewTree = {
        { 1, "Impaan the Imprisoner", "Hold Impaan's attention and face him away from the group. Focus healing on the tank. Attack from behind Impaan.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Elder Shaman Bloodmane"] = {
    overview = "Elder Shaman Bloodmane leads the Blackmaw shamans and totemics. Bring interrupts.",
    roles = {
        tank = { "Keep Bloodmane in place so the group can interrupt him and his shamans." },
        healer = { "Heal through the shamans' spells." },
        dps = { "Interrupt Bloodmane and the Blackmaw Shamans and Totemics, and destroy their totems." },
    },
    overviewTree = {
        { 1, "Elder Shaman Bloodmane", "Keep Bloodmane in place so the group can interrupt him and his shamans. Heal through the shamans' spells. Interrupt Bloodmane and the Blackmaw Shamans and Totemics, and destroy their totems.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Bonesnout the Unbroken"] = {
    overview = "Bonesnout the Unbroken is an undying boar empowered by the Legashi Ritualists.",
    roles = {
        tank = { "Pull Bonesnout away from any Legashi Ritualists still alive." },
        healer = { "Expect Bonesnout to hit harder while the ritualists empower him." },
        dps = { "Kill or crowd control the Legashi Ritualists first." },
    },
    overviewTree = {
        { 1, "Bonesnout the Unbroken", "Pull Bonesnout away from any Legashi Ritualists still alive. Expect Bonesnout to hit harder while the ritualists empower him. Kill or crowd control the Legashi Ritualists first.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Varrox Bleakhoof"] = {
    overview = "Varrox Bleakhoof is a satyr lord of the Legashi and the highest-level boss recorded in Blackmaw Hold. His abilities are not yet recorded.",
    roles = {
        tank = { "Hold Varrox's attention and face him away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Varrox." },
    },
    overviewTree = {
        { 1, "Varrox Bleakhoof", "Hold Varrox's attention and face him away from the group. Focus healing on the tank. Attack from behind Varrox.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Blackmaw Behemoth"] = {
    overview = "The Blackmaw Behemoth is a huge furbolg champion. Its abilities are not yet recorded.",
    roles = {
        tank = { "Face the Behemoth away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Behemoth." },
    },
    overviewTree = {
        { 1, "Blackmaw Behemoth", "Face the Behemoth away from the group. Focus healing on the tank. Attack from behind the Behemoth.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Unbound Spirit"] = {
    overview = "The Unbound Spirit waits at the end of Blackmaw Hold. Its abilities are not yet recorded.",
    roles = {
        tank = { "Hold the Spirit's attention." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Spirit." },
    },
    overviewTree = {
        { 1, "Unbound Spirit", "Hold the Spirit's attention. Focus healing on the tank. Attack from behind the Spirit.", 0, 0, nil, nil, nil },
    },
}
J.BlackmawHold["Moontouched Wanderer (Rare)"] = {
    overview = "The Moontouched Wanderer is a rare beast that does not always appear in Blackmaw Hold.",
    roles = {
        tank = { "Face the Wanderer away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind the Wanderer." },
    },
    overviewTree = {
        { 1, "Moontouched Wanderer (Rare)", "Face the Wanderer away from the group. Focus healing on the tank. Attack from behind the Wanderer.", 0, 0, nil, nil, nil },
    },
}

J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Snowtalon"] = {
    overview = "Snowtalon is a great beast that fights in melee.",
    roles = {
        tank = { "Face Snowtalon away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Snowtalon." },
    },
    overviewTree = {
        { 1, "Snowtalon", "Face Snowtalon away from the group. Focus healing on the tank. Attack from behind Snowtalon.", 0, 0, nil, nil, nil },
    },
}
J.ShapersTerrace["Cinder"] = {
    overview = "Cinder is a fiery beast that fights in melee.",
    roles = {
        tank = { "Face Cinder away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Cinder." },
    },
    overviewTree = {
        { 1, "Cinder", "Face Cinder away from the group. Focus healing on the tank. Attack from behind Cinder.", 0, 0, nil, nil, nil },
    },
}
J.ShapersTerrace["Vitrix"] = {
    overview = "Vitrix poisons its target with |cFF2959D3|Hspell:1312869|h[Leech Poison]|h|r and strikes with |cFF2959D3|Hspell:1312870|h[Poison Shock]|h|r.",
    roles = {
        tank = { "Face Vitrix away from the group." },
        healer = { "Remove poisons from players hit by |cFF2959D3|Hspell:1312869|h[Leech Poison]|h|r." },
        dps = { "Attack from behind Vitrix." },
    },
    overviewTree = {
        { 1, "Vitrix", "Face Vitrix away from the group. Remove poisons from players hit by |cFF2959D3|Hspell:1312869|h[Leech Poison]|h|r. Attack from behind Vitrix.", 0, 0, nil, nil, nil },
        { 2, "Leech Poison", "", 1, 0, 1312869, nil, nil },
        { 2, "Poison Shock", "", 1, 0, 1312870, nil, nil },
    },
}
J.ShapersTerrace["Bolt"] = {
    overview = "Bolt is a storm beast that fights in melee.",
    roles = {
        tank = { "Face Bolt away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Bolt." },
    },
    overviewTree = {
        { 1, "Bolt", "Face Bolt away from the group. Focus healing on the tank. Attack from behind Bolt.", 0, 0, nil, nil, nil },
    },
}
J.ShapersTerrace["Nanaya"] = {
    overview = "Nanaya is the final guardian of the Shaper's Terrace.",
    roles = {
        tank = { "Hold Nanaya's attention and face her away from the group." },
        healer = { "Focus healing on the tank." },
        dps = { "Attack from behind Nanaya." },
    },
    overviewTree = {
        { 1, "Nanaya", "Hold Nanaya's attention and face her away from the group. Focus healing on the tank. Attack from behind Nanaya.", 0, 0, nil, nil, nil },
    },
}


-- Added November 19, 2026 (Wowhead WoW: Forever data and dungeon guides).
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Captain Dreadrise"] = {
    overview = "Captain Dreadrise traps a random player in a drowning bubble with |cFF2959D3|Hspell:1282842|h[Embrine]|h|r and hits the whole group with |cFF2959D3|Hspell:1282860|h[Waterbolt Volley]|h|r.",
    roles = {
        tank = { "Dreadrise can be stunned; save your stuns for |cFF2959D3|Hspell:1282860|h[Waterbolt Volley]|h|r." },
        healer = { "Heal the player trapped by |cFF2959D3|Hspell:1282842|h[Embrine]|h|r until the bubble breaks." },
        dps = { "Destroy the Abyssal Bubble from |cFF2959D3|Hspell:1282842|h[Embrine]|h|r quickly, and interrupt |cFF2959D3|Hspell:1282860|h[Waterbolt Volley]|h|r." },
    },
    overviewTree = {
        { 1, "Captain Dreadrise", "Dreadrise can be stunned; save your stuns for |cFF2959D3|Hspell:1282860|h[Waterbolt Volley]|h|r. Heal the player trapped by |cFF2959D3|Hspell:1282842|h[Embrine]|h|r until the bubble breaks. Destroy the Abyssal Bubble from |cFF2959D3|Hspell:1282842|h[Embrine]|h|r quickly, and interrupt |cFF2959D3|Hspell:1282860|h[Waterbolt Volley]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Embrine", "", 1, 0, 1282842, nil, nil },
        { 2, "Waterbolt Volley", "", 1, 0, 1282860, nil, nil },
    },
}
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Primeval Elemental"] = {
    overview = "The Primeval Elemental rises in a sunken chamber once the Undying Offering trolls are dead. It casts |cFF2959D3|Hspell:1290978|h[Waterbolt]|h|r and channels |cFF2959D3|Hspell:1290980|h[Freeze Water]|h|r, slowing everyone nearby.",
    roles = {
        tank = { "Hold the Elemental's attention; it fights at range with |cFF2959D3|Hspell:1290978|h[Waterbolt]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:1290980|h[Freeze Water]|h|r; it hits everyone nearby." },
        dps = { "Interrupt |cFF2959D3|Hspell:1290978|h[Waterbolt]|h|r." },
    },
    overviewTree = {
        { 1, "Primeval Elemental", "Hold the Elemental's attention; it fights at range with |cFF2959D3|Hspell:1290978|h[Waterbolt]|h|r. Heal through |cFF2959D3|Hspell:1290980|h[Freeze Water]|h|r; it hits everyone nearby. Interrupt |cFF2959D3|Hspell:1290978|h[Waterbolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Waterbolt", "", 1, 0, 1290978, nil, nil },
        { 2, "Freeze Water", "", 1, 0, 1290980, nil, nil },
    },
}
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Min'loth the Serpent"] = {
    overview = "Min'loth fights in two stages. In troll form Min'loth casts |cFF2959D3|Hspell:1283250|h[Drench]|h|r, |cFF2959D3|Hspell:1283266|h[Drain Blood]|h|r and |cFF2959D3|Hspell:1313471|h[Fear]|h|r and channels |cFF2959D3|Hspell:1283233|h[Deluge]|h|r. Then Min'loth casts |cFF2959D3|Hspell:1283295|h[Transform]|h|r, heals to full health and fights as a serpent with |cFF2959D3|Hspell:1283313|h[Poison Bolt Volley]|h|r and |cFF2959D3|Hspell:1283327|h[Fatal Bite]|h|r.",
    roles = {
        tank = { "Min'loth heals to full health with |cFF2959D3|Hspell:1283295|h[Transform]|h|r; save your cooldowns for the serpent stage." },
        healer = { "Dispel |cFF2959D3|Hspell:1313471|h[Fear]|h|r and cure the poison from |cFF2959D3|Hspell:1283313|h[Poison Bolt Volley]|h|r; the serpent stage is the hardest on healers." },
        dps = { "Interrupt |cFF2959D3|Hspell:1283250|h[Drench]|h|r and |cFF2959D3|Hspell:1283266|h[Drain Blood]|h|r in troll form." },
    },
    overviewTree = {
        { 1, "Min'loth the Serpent", "Min'loth heals to full health with |cFF2959D3|Hspell:1283295|h[Transform]|h|r; save your cooldowns for the serpent stage. Dispel |cFF2959D3|Hspell:1313471|h[Fear]|h|r and cure the poison from |cFF2959D3|Hspell:1283313|h[Poison Bolt Volley]|h|r; the serpent stage is the hardest on healers. Interrupt |cFF2959D3|Hspell:1283250|h[Drench]|h|r and |cFF2959D3|Hspell:1283266|h[Drain Blood]|h|r in troll form.", 0, 0, nil, nil, nil },
        { 0, "Stage One: Troll Form", "Min'loth fights in troll form, casting spells at the group.", 1, 0, nil, nil, nil },
        { 2, "Drench", "", 2, 0, 1283250, nil, nil },
        { 2, "Drain Blood", "", 2, 0, 1283266, nil, nil },
        { 2, "Deluge", "", 2, 0, 1283233, nil, nil },
        { 2, "Fear", "", 2, 0, 1313471, nil, nil },
        { 0, "Stage Two: Serpent Form", "Min'loth casts Transform, becomes a great serpent and heals to full health.", 1, 0, nil, nil, nil },
        { 2, "Transform", "", 2, 0, 1283295, nil, nil },
        { 2, "Poison Bolt Volley", "", 2, 0, 1283313, nil, nil },
        { 2, "Fatal Bite", "", 2, 0, 1283327, nil, nil },
    },
    stages = {
        { "Stage One: Troll Form", "Min'loth fights in troll form, casting spells at the group.", 0 },
        { "Stage Two: Serpent Form", "Min'loth casts Transform, becomes a great serpent and heals to full health.", 0 },
    },
}
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Umbra (Rare)"] = {
    overview = "Umbra is a rare murloc that bleeds its target with |cFF2959D3|Hspell:1283423|h[Rend]|h|r.",
    roles = {
        tank = { "Face Umbra away from the group." },
        healer = { "Heal through |cFF2959D3|Hspell:1283423|h[Rend]|h|r on the tank." },
        dps = { "Attack from behind Umbra." },
    },
    overviewTree = {
        { 1, "Umbra (Rare)", "Face Umbra away from the group. Heal through |cFF2959D3|Hspell:1283423|h[Rend]|h|r on the tank. Attack from behind Umbra.", 0, 0, nil, nil, nil },
        { 2, "Rend", "", 1, 0, 1283423, nil, nil },
    },
}
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["Gill (Rare)"] = {
    overview = "Gill is a rare goblin who hurls explosives with |cFF2959D3|Hspell:1291692|h[Throw Dynamite]|h|r.",
    roles = {
        tank = { "Hold Gill's attention." },
        healer = { "Heal anyone caught by |cFF2959D3|Hspell:1291692|h[Throw Dynamite]|h|r." },
        dps = { "Move out of the area where |cFF2959D3|Hspell:1291692|h[Throw Dynamite]|h|r lands." },
    },
    overviewTree = {
        { 1, "Gill (Rare)", "Hold Gill's attention. Heal anyone caught by |cFF2959D3|Hspell:1291692|h[Throw Dynamite]|h|r. Move out of the area where |cFF2959D3|Hspell:1291692|h[Throw Dynamite]|h|r lands.", 0, 0, nil, nil, nil },
        { 2, "Throw Dynamite", "", 1, 0, 1291692, nil, nil },
    },
}
J.TheDrownedCity = J.TheDrownedCity or {}
J.TheDrownedCity["\"Pyromancer\" Braxton (Rare)"] = {
    overview = "Braxton is a rare pirate who stuns his target with |cFF2959D3|Hspell:1291712|h[Head Smash]|h|r.",
    roles = {
        tank = { "Expect short stuns from |cFF2959D3|Hspell:1291712|h[Head Smash]|h|r; keep your threat high." },
        healer = { "Keep the tank topped up through the |cFF2959D3|Hspell:1291712|h[Head Smash]|h|r stuns." },
        dps = { "Burn Braxton down quickly." },
    },
    overviewTree = {
        { 1, "\"Pyromancer\" Braxton (Rare)", "Expect short stuns from |cFF2959D3|Hspell:1291712|h[Head Smash]|h|r; keep your threat high. Keep the tank topped up through the |cFF2959D3|Hspell:1291712|h[Head Smash]|h|r stuns. Burn Braxton down quickly.", 0, 0, nil, nil, nil },
        { 2, "Head Smash", "", 1, 0, 1291712, nil, nil },
    },
}
J.BlackmawHold = J.BlackmawHold or {}
J.BlackmawHold["Mopes (Rare)"] = {
    overview = "Mopes is a rare caster who hurls |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r and curses players with |cFF2959D3|Hspell:14868|h[Curse of Agony]|h|r.",
    roles = {
        tank = { "Hold Mopes's attention." },
        healer = { "Remove |cFF2959D3|Hspell:14868|h[Curse of Agony]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Mopes (Rare)", "Hold Mopes's attention. Remove |cFF2959D3|Hspell:14868|h[Curse of Agony]|h|r. Interrupt |cFF2959D3|Hspell:9613|h[Shadow Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Shadow Bolt", "", 1, 0, 9613, nil, nil },
        { 2, "Curse of Agony", "", 1, 0, 14868, nil, nil },
    },
}
J.BlackmawHold = J.BlackmawHold or {}
J.BlackmawHold["Tunnelweb Matriarch (Rare)"] = {
    overview = "The Tunnelweb Matriarch is a rare spider that poisons her target with |cFF2959D3|Hspell:744|h[Poison]|h|r and roots players with |cFF2959D3|Hspell:745|h[Web]|h|r.",
    roles = {
        tank = { "Hold the Matriarch in place; |cFF2959D3|Hspell:745|h[Web]|h|r can root you." },
        healer = { "Cure poison from |cFF2959D3|Hspell:744|h[Poison]|h|r." },
        dps = { "Attack from behind the Matriarch." },
    },
    overviewTree = {
        { 1, "Tunnelweb Matriarch (Rare)", "Hold the Matriarch in place; |cFF2959D3|Hspell:745|h[Web]|h|r can root you. Cure poison from |cFF2959D3|Hspell:744|h[Poison]|h|r. Attack from behind the Matriarch.", 0, 0, nil, nil, nil },
        { 2, "Poison", "", 1, 0, 744, nil, nil },
        { 2, "Web", "", 1, 0, 745, nil, nil },
    },
}

J.BlackmawHold = J.BlackmawHold or {}
J.BlackmawHold["Gortek the Apprentice (Rare)"] = {
    overview = "Gortek is a rare shaman who casts |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r and |cFF2959D3|Hspell:13281|h[Earth Shock]|h|r.",
    roles = {
        tank = { "Hold Gortek's attention." },
        healer = { "Keep the tank topped up through |cFF2959D3|Hspell:13281|h[Earth Shock]|h|r." },
        dps = { "Interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r." },
    },
    overviewTree = {
        { 1, "Gortek the Apprentice (Rare)", "Hold Gortek's attention. Keep the tank topped up through |cFF2959D3|Hspell:13281|h[Earth Shock]|h|r. Interrupt |cFF2959D3|Hspell:9532|h[Lightning Bolt]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Lightning Bolt", "", 1, 0, 9532, nil, nil },
        { 2, "Earth Shock", "", 1, 0, 13281, nil, nil },
    },
}

J.AlcazPrison = J.AlcazPrison or {}
J.AlcazPrison["Tidemistress Ca'zass"] = {
    overview = "Tidemistress Ca'zass hits the group with |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r, roots players with |cFF2959D3|Hspell:15532|h[Frost Nova]|h|r and calls down |cFF2959D3|Hspell:1271375|h[Blizzard]|h|r.",
    roles = {
        tank = { "Keep Ca'zass near you; |cFF2959D3|Hspell:15532|h[Frost Nova]|h|r can root you in place." },
        healer = { "Heal through |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r; it hits everyone in range." },
        dps = { "Interrupt |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r and move out of |cFF2959D3|Hspell:1271375|h[Blizzard]|h|r." },
    },
    overviewTree = {
        { 1, "Tidemistress Ca'zass", "Keep Ca'zass near you; |cFF2959D3|Hspell:15532|h[Frost Nova]|h|r can root you in place. Heal through |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r; it hits everyone in range. Interrupt |cFF2959D3|Hspell:8398|h[Frostbolt Volley]|h|r and move out of |cFF2959D3|Hspell:1271375|h[Blizzard]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Frostbolt Volley", "", 1, 0, 8398, nil, nil },
        { 2, "Frost Nova", "", 1, 0, 15532, nil, nil },
        { 2, "Blizzard", "", 1, 0, 1271375, nil, nil },
    },
}
J.AlcazPrison = J.AlcazPrison or {}
J.AlcazPrison["Overseer Wrex"] = {
    overview = "Overseer Wrex wounds the tank with |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r and empowers himself with |cFF2959D3|Hspell:9128|h[Battle Shout]|h|r.",
    roles = {
        tank = { "|cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r reduces the healing you receive; use cooldowns if your health drops low." },
        healer = { "Keep the tank topped up through |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r." },
        dps = { "Attack from behind Wrex." },
    },
    overviewTree = {
        { 1, "Overseer Wrex", "|cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r reduces the healing you receive; use cooldowns if your health drops low. Keep the tank topped up through |cFF2959D3|Hspell:16856|h[Mortal Strike]|h|r. Attack from behind Wrex.", 0, 0, nil, nil, nil },
        { 2, "Mortal Strike", "", 1, 0, 16856, nil, nil },
        { 2, "Battle Shout", "", 1, 0, 9128, nil, nil },
    },
}
J.AlcazPrison = J.AlcazPrison or {}
J.AlcazPrison["Katerina the Cleaner"] = {
    overview = "Katerina the Cleaner bleeds players with |cFF2959D3|Hspell:1271761|h[Grievous Garrote]|h|r and poisons them with |cFF2959D3|Hspell:3583|h[Deadly Poison]|h|r.",
    roles = {
        tank = { "Hold Katerina's attention." },
        healer = { "Heal the target of |cFF2959D3|Hspell:1271761|h[Grievous Garrote]|h|r and cure |cFF2959D3|Hspell:3583|h[Deadly Poison]|h|r." },
        dps = { "Burn Katerina down quickly." },
    },
    overviewTree = {
        { 1, "Katerina the Cleaner", "Hold Katerina's attention. Heal the target of |cFF2959D3|Hspell:1271761|h[Grievous Garrote]|h|r and cure |cFF2959D3|Hspell:3583|h[Deadly Poison]|h|r. Burn Katerina down quickly.", 0, 0, nil, nil, nil },
        { 2, "Grievous Garrote", "", 1, 0, 1271761, nil, nil },
        { 2, "Deadly Poison", "", 1, 0, 3583, nil, nil },
    },
}
J.AlcazPrison = J.AlcazPrison or {}
J.AlcazPrison["The Questioner"] = {
    overview = "The Questioner bleeds the tank with |cFF2959D3|Hspell:12054|h[Rend]|h|r and steals health with |cFF2959D3|Hspell:17620|h[Drain Life]|h|r.",
    roles = {
        tank = { "Hold the Questioner's attention; |cFF2959D3|Hspell:17620|h[Drain Life]|h|r heals him." },
        healer = { "Heal through |cFF2959D3|Hspell:12054|h[Rend]|h|r on the tank." },
        dps = { "Interrupt |cFF2959D3|Hspell:17620|h[Drain Life]|h|r." },
    },
    overviewTree = {
        { 1, "The Questioner", "Hold the Questioner's attention; |cFF2959D3|Hspell:17620|h[Drain Life]|h|r heals him. Heal through |cFF2959D3|Hspell:12054|h[Rend]|h|r on the tank. Interrupt |cFF2959D3|Hspell:17620|h[Drain Life]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Drain Life", "", 1, 0, 17620, nil, nil },
        { 2, "Rend", "", 1, 0, 12054, nil, nil },
    },
}
J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Titanosaur"] = {
    overview = "The Titanosaur crushes its target with |cFF2959D3|Hspell:1294312|h[Mighty Blow]|h|r and scatters the group with |cFF2959D3|Hspell:1294313|h[Terrifying Roar]|h|r.",
    roles = {
        tank = { "Use a cooldown for |cFF2959D3|Hspell:1294312|h[Mighty Blow]|h|r." },
        healer = { "Keep the tank topped up through |cFF2959D3|Hspell:1294312|h[Mighty Blow]|h|r." },
        dps = { "Use fear-breaking effects on |cFF2959D3|Hspell:1294313|h[Terrifying Roar]|h|r." },
    },
    overviewTree = {
        { 1, "Titanosaur", "Use a cooldown for |cFF2959D3|Hspell:1294312|h[Mighty Blow]|h|r. Keep the tank topped up through |cFF2959D3|Hspell:1294312|h[Mighty Blow]|h|r. Use fear-breaking effects on |cFF2959D3|Hspell:1294313|h[Terrifying Roar]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Mighty Blow", "", 1, 0, 1294312, nil, nil },
        { 2, "Terrifying Roar", "", 1, 0, 1294313, nil, nil },
    },
}
J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Venomridge"] = {
    overview = "Venomridge poisons the group with |cFF2959D3|Hspell:1310365|h[Poison Bolt Volley]|h|r and slows its target with |cFF2959D3|Hspell:3604|h[Tendon Rip]|h|r.",
    roles = {
        tank = { "Face Venomridge away from the group." },
        healer = { "Cure the poison from |cFF2959D3|Hspell:1310365|h[Poison Bolt Volley]|h|r." },
        dps = { "Attack from behind Venomridge." },
    },
    overviewTree = {
        { 1, "Venomridge", "Face Venomridge away from the group. Cure the poison from |cFF2959D3|Hspell:1310365|h[Poison Bolt Volley]|h|r. Attack from behind Venomridge.", 0, 0, nil, nil, nil },
        { 2, "Poison Bolt Volley", "", 1, 0, 1310365, nil, nil },
        { 2, "Tendon Rip", "", 1, 0, 3604, nil, nil },
    },
}
J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Thunderhoof"] = {
    overview = "Thunderhoof casts |cFF2959D3|Hspell:1310513|h[Chain Lightning]|h|r, hits everyone nearby with |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r and leaves |cFF2959D3|Hspell:1301404|h[Lightning Cloud]|h|r on the ground.",
    roles = {
        tank = { "Keep Thunderhoof away from the group to limit |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r." },
        healer = { "Heal through |cFF2959D3|Hspell:1310513|h[Chain Lightning]|h|r." },
        dps = { "Spread out against |cFF2959D3|Hspell:1310513|h[Chain Lightning]|h|r and move out of |cFF2959D3|Hspell:1301404|h[Lightning Cloud]|h|r." },
    },
    overviewTree = {
        { 1, "Thunderhoof", "Keep Thunderhoof away from the group to limit |cFF2959D3|Hspell:8078|h[Thunderclap]|h|r. Heal through |cFF2959D3|Hspell:1310513|h[Chain Lightning]|h|r. Spread out against |cFF2959D3|Hspell:1310513|h[Chain Lightning]|h|r and move out of |cFF2959D3|Hspell:1301404|h[Lightning Cloud]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Chain Lightning", "", 1, 0, 1310513, nil, nil },
        { 2, "Thunderclap", "", 1, 0, 8078, nil, nil },
        { 2, "Lightning Cloud", "", 1, 0, 1301404, nil, nil },
    },
}
J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Direhorn Matriarch"] = {
    overview = "The Direhorn Matriarch charges players with |cFF2959D3|Hspell:1287876|h[Trihorn Charge]|h|r, pierces the tank with |cFF2959D3|Hspell:1287886|h[Puncture]|h|r and sweeps behind her with |cFF2959D3|Hspell:1287872|h[Tail Lash]|h|r.",
    roles = {
        tank = { "Keep the Matriarch facing you so only you take |cFF2959D3|Hspell:1287886|h[Puncture]|h|r." },
        healer = { "Heal the targets of |cFF2959D3|Hspell:1287876|h[Trihorn Charge]|h|r." },
        dps = { "Stand at her sides to avoid |cFF2959D3|Hspell:1287872|h[Tail Lash]|h|r." },
    },
    overviewTree = {
        { 1, "Direhorn Matriarch", "Keep the Matriarch facing you so only you take |cFF2959D3|Hspell:1287886|h[Puncture]|h|r. Heal the targets of |cFF2959D3|Hspell:1287876|h[Trihorn Charge]|h|r. Stand at her sides to avoid |cFF2959D3|Hspell:1287872|h[Tail Lash]|h|r.", 0, 0, nil, nil, nil },
        { 2, "Trihorn Charge", "", 1, 0, 1287876, nil, nil },
        { 2, "Puncture", "", 1, 0, 1287886, nil, nil },
        { 2, "Tail Lash", "", 1, 0, 1287872, nil, nil },
    },
}
J.ShapersTerrace = J.ShapersTerrace or {}
J.ShapersTerrace["Izha'Rel and Tor'Rel"] = {
    overview = "Izha'Rel slows players with |cFF2959D3|Hspell:15089|h[Frost Shock]|h|r while Tor'Rel burns them with |cFF2959D3|Hspell:1287756|h[Fiery Talons]|h|r and goes |cFF2959D3|Hspell:1287747|h[Berserk]|h|r.",
    roles = {
        tank = { "Pick up both raptors and keep them together." },
        healer = { "Expect heavy damage on the tank once Tor'Rel goes |cFF2959D3|Hspell:1287747|h[Berserk]|h|r." },
        dps = { "Kill one raptor at a time." },
    },
    overviewTree = {
        { 1, "Izha'Rel and Tor'Rel", "Pick up both raptors and keep them together. Expect heavy damage on the tank once Tor'Rel goes |cFF2959D3|Hspell:1287747|h[Berserk]|h|r. Kill one raptor at a time.", 0, 0, nil, nil, nil },
        { 2, "Frost Shock", "", 1, 0, 15089, nil, nil },
        { 2, "Fiery Talons", "", 1, 0, 1287756, nil, nil },
        { 2, "Berserk", "", 1, 0, 1287747, nil, nil },
    },
}

J.StratholmeMainGate = J.StratholmeMainGate or {}
J.StratholmeMainGate["Crimson Hammersmith"] = {
    overview = "The Crimson Hammersmith fights in melee and has no special abilities.",
    roles = {
        tank = { "Hold the Hammersmith's attention." },
        healer = { "Keep the tank healed." },
        dps = { "Attack from behind the Hammersmith." },
    },
    overviewTree = {
        { 1, "Crimson Hammersmith", "Hold the Hammersmith's attention. Keep the tank healed. Attack from behind the Hammersmith.", 0, 0, nil, nil, nil },
    },
}
J.StratholmeServiceEntrance = J.StratholmeServiceEntrance or {}
J.StratholmeServiceEntrance["Black Guard Swordsmith"] = {
    overview = "The Black Guard Swordsmith fights in melee and has no special abilities.",
    roles = {
        tank = { "Hold the Swordsmith's attention." },
        healer = { "Keep the tank healed." },
        dps = { "Attack from behind the Swordsmith." },
    },
    overviewTree = {
        { 1, "Black Guard Swordsmith", "Hold the Swordsmith's attention. Keep the tank healed. Attack from behind the Swordsmith.", 0, 0, nil, nil, nil },
    },
}


-- Scarlet Monastery is listed as four wings; each wing reads the shared boss data.
for _, wing in ipairs({ "Graveyard", "Library", "Armory", "Cathedral" }) do
    J["ScarletMonastery" .. wing] = J.ScarletMonastery
end
