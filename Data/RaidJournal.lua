--[[
    DungeonSmart - Data/RaidJournal.lua
    Boss Overview text, Tanks / Healers / Damage Dealers tips and stages
    (see DungeonSmart's Data/Journal.lua for the format).
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.journal = EJ.journal or {}
local J = EJ.journal

local function link(id, name) return "|cFF2959D3|Hspell:" .. id .. "|h[" .. name .. "]|h|r" end
local FLAME, CLEAVE, TAIL, WING = link(18435, "Flame Breath"), link(19983, "Cleave"), link(15847, "Tail Sweep"), link(18500, "Wing Buffet")
local KNOCK, FIREBALL, DEEP, HEATED = link(19633, "Knock Away"), link(18392, "Fireball"), link(17086, "Deep Breath"), link(22191, "Heated Ground")

local stages = {
    { "Stage One: The Broodmother", "Onyxia fights on the ground until she reaches 65% health.", 0 },
    { "Stage Two: Taking Flight", "At 65% health Onyxia takes to the air, raining fire on the raid while Onyxian Whelps pour out of the side lairs.", 0 },
    { "Stage Three: Final Stand", "At 40% health Onyxia lands again and fights with every ability she has, while the lair floor erupts in flame.", 0 },
}

J.OnyxiasLair = J.OnyxiasLair or {}
J.OnyxiasLair["Onyxia"] = {
    overview = "Onyxia fights in three stages: on the ground, in the air, and on the ground again for a final stand. Fire resistance helps against her breath and fireballs.",
    roles = {
        tank = {
            "Tank Onyxia with her side to the raid so " .. FLAME .. " and " .. TAIL .. " hit no one else.",
            KNOCK .. " lowers your threat, so build a strong lead before damage dealers start.",
            "In Stage Two, off-tanks pick up the Onyxian Whelps coming out of the side lairs.",
        },
        healer = {
            "Expect heavy damage on the tank in Stages One and Three.",
            "In Stage Two, heal the targets of " .. FIREBALL .. " and anyone caught by " .. DEEP .. ".",
        },
        dps = {
            "Never stand in front of Onyxia or behind her tail.",
            "In Stage Two, spread out against " .. FIREBALL .. " and move out of " .. DEEP .. "'s path when she flies to one side of the lair.",
            "Kill the Onyxian Whelps quickly before they overwhelm the raid.",
        },
    },
    overviewTree = {
        { 1, "Onyxia", "Fire resistance helps against her breath and fireballs. Never stand in front of her or behind her tail.", 0, 0, nil, nil, 8570 },
        { 0, stages[1][1], stages[1][2], 1, 0, nil, nil, nil },
        { 2, "Flame Breath", "Onyxia breathes fire in a cone in front of her.", 2, 0, 18435, "spell_fire_fire", nil },
        { 2, "Cleave", "Onyxia strikes her current target and those beside it.", 2, 1, 19983, "ability_warrior_cleave", nil },
        { 2, "Tail Sweep", "Onyxia sweeps her tail behind her, knocking back anyone standing there.", 2, 0, 15847, "inv_misc_monsterscales_05", nil },
        { 2, "Wing Buffet", "Onyxia beats her wings, damaging and knocking back players in front of her.", 2, 0, 18500, "inv_misc_monsterscales_14", nil },
        { 2, "Knock Away", "Onyxia knocks her current target away and reduces its threat.", 2, 1, 19633, "inv_gauntlets_05", nil },
        { 0, stages[2][1], stages[2][2], 1, 0, nil, nil, nil },
        { 2, "Fireball", "Onyxia hurls fireballs at random players, damaging them and anyone nearby.", 2, 0, 18392, "spell_fire_fireball02", nil },
        { 2, "Deep Breath", "Onyxia flies to one side of her lair and breathes fire across it, burning everyone in its path.", 2, 16, 17086, "spell_fire_selfdestruct", nil },
        { 1, "Onyxian Whelp", "Whelps swarm out of the side lairs. Pick them up and kill them quickly.", 2, 0, nil, nil, nil },
        { 0, stages[3][1], stages[3][2], 1, 0, nil, nil, nil },
        { 2, "Heated Ground", "The lair floor cracks and erupts in flame beneath the raid.", 2, 0, 22191, "spell_fire_lavaspawn", nil },
    },
    stages = stages,
    sections = {
        { 0, stages[1][1], stages[1][2], 0, 0, nil, nil, nil },
        { 2, "Flame Breath", "Onyxia breathes fire in a cone in front of her.", 1, 0, 18435, "spell_fire_fire", nil },
        { 2, "Cleave", "Onyxia strikes her current target and those beside it.", 1, 1, 19983, "ability_warrior_cleave", nil },
        { 2, "Tail Sweep", "Onyxia sweeps her tail behind her, knocking back anyone standing there.", 1, 0, 15847, "inv_misc_monsterscales_05", nil },
        { 2, "Wing Buffet", "Onyxia beats her wings, damaging and knocking back players in front of her.", 1, 0, 18500, "inv_misc_monsterscales_14", nil },
        { 2, "Knock Away", "Onyxia knocks her current target away and reduces its threat.", 1, 1, 19633, "inv_gauntlets_05", nil },
        { 0, stages[2][1], stages[2][2], 0, 0, nil, nil, nil },
        { 2, "Fireball", "Onyxia hurls fireballs at random players, damaging them and anyone nearby.", 1, 0, 18392, "spell_fire_fireball02", nil },
        { 2, "Deep Breath", "Onyxia flies to one side of her lair and breathes fire across it, burning everyone in its path.", 1, 16, 17086, "spell_fire_selfdestruct", nil },
        { 1, "Onyxian Whelp", "Whelps swarm out of the side lairs. Pick them up and kill them quickly.", 1, 0, nil, nil, nil },
        { 0, stages[3][1], stages[3][2], 0, 0, nil, nil, nil },
        { 2, "Heated Ground", "The lair floor cracks and erupts in flame beneath the raid.", 1, 0, 22191, "spell_fire_lavaspawn", nil },
    },
}
