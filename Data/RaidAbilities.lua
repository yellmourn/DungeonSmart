--[[
    DungeonSmart - Data/RaidAbilities.lua
    Boss abilities for the Abilities tab (see DungeonSmart's Data/Abilities.lua).
    Onyxia's spells are from Wowhead's WoW: Forever NPC data. The Barrow Deeps
    and Hyjal Summit abilities are not known yet.
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.bossAbilities = EJ.bossAbilities or {}
local A = EJ.bossAbilities

A.OnyxiasLair = A.OnyxiasLair or {}
A.OnyxiasLair["Onyxia"] = {
    { 18435, "Flame Breath", "spell_fire_fire", "Onyxia breathes fire in a cone in front of her." },
    { 19983, "Cleave", "ability_warrior_cleave", "Onyxia strikes her current target and those beside it." },
    { 15847, "Tail Sweep", "inv_misc_monsterscales_05", "Onyxia sweeps her tail behind her, knocking back anyone standing there." },
    { 18500, "Wing Buffet", "inv_misc_monsterscales_14", "Onyxia beats her wings, damaging and knocking back players in front of her." },
    { 19633, "Knock Away", "inv_gauntlets_05", "Onyxia knocks her current target away and reduces its threat." },
    { 18392, "Fireball", "spell_fire_fireball02", "While airborne, Onyxia hurls fireballs at random players, damaging them and anyone nearby." },
    { 17086, "Deep Breath", "spell_fire_selfdestruct", "Onyxia flies to one side of her lair and breathes fire across it, burning everyone in its path." },
    { 22191, "Heated Ground", "spell_fire_lavaspawn", "In the final stage, the lair floor cracks and erupts in flame beneath the raid." },
}
