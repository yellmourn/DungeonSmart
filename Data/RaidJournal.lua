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
    overview = "Onyxia fights in three stages: on the ground, in the air, and on the ground again for a final stand. In WoW: Forever she has been tuned up, Deep Breath has been reworked and elite Onyxian Lair Guards join the fight. Fire resistance helps against her breath and fireballs.",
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
        { 2, "Engulfing Flames", "Flames left behind by Deep Breath, burning players who stand in them.", 2, 0, 1297589, nil, nil },
        { 1, "Onyxian Whelp", "Whelps swarm out of the side lairs. Pick them up and kill them quickly.", 2, 0, nil, nil, nil },
        { 0, stages[3][1], stages[3][2], 1, 0, nil, nil, nil },
        { 2, "Lava Eruption", "Lava erupts from the cracks in the lair floor, dealing heavy Fire damage.", 2, 0, 1297431, "spell_fire_lavaspawn", nil },
        { 0, "Lair Guards", "New in WoW: Forever. Onyxia calls elite Onyxian Lair Guards into the fight.", 1, 0, nil, nil, nil },
        { 1, "Onyxian Lair Guard", "An elite dragonkin that fights alongside Onyxia. Tank it away from the raid.", 2, 0, nil, nil, nil },
        { 2, "Blast Nova", "The Lair Guard blasts everyone within 12 yards with Fire.", 3, 0, 1298428, nil, nil },
        { 2, "Ignite Weapon", "The Lair Guard's melee attacks also burn everyone within 5 yards of its target.", 3, 1, 1298438, nil, nil },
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
        { 2, "Engulfing Flames", "Flames left behind by Deep Breath, burning players who stand in them.", 1, 0, 1297589, nil, nil },
        { 1, "Onyxian Whelp", "Whelps swarm out of the side lairs. Pick them up and kill them quickly.", 1, 0, nil, nil, nil },
        { 0, stages[3][1], stages[3][2], 0, 0, nil, nil, nil },
        { 2, "Lava Eruption", "Lava erupts from the cracks in the lair floor, dealing heavy Fire damage.", 1, 0, 1297431, "spell_fire_lavaspawn", nil },
        { 0, "Lair Guards", "New in WoW: Forever. Onyxia calls elite Onyxian Lair Guards into the fight.", 0, 0, nil, nil, nil },
        { 1, "Onyxian Lair Guard", "An elite dragonkin that fights alongside Onyxia. Tank it away from the raid.", 1, 0, nil, nil, nil },
        { 2, "Blast Nova", "The Lair Guard blasts everyone within 12 yards with Fire.", 2, 0, 1298428, nil, nil },
        { 2, "Ignite Weapon", "The Lair Guard's melee attacks also burn everyone within 5 yards of its target.", 2, 1, 1298438, nil, nil },
    },
}

local FRIGID, SMASH, TOSS = link(1302882, "Frigid Squall"), link(1304936, "Furious Smash"), link(1302770, "Snowlder Toss")
local POWER, FLOOD, TEARS = link(1311134, "Power Overwhelming"), link(1293569, "Merciless Flood"), link(1293400, "Summon Tears")
local PRESS, SWELL = link(1293599, "Hydraulic Press"), link(1293604, "Violent Swell")

-- Barrow Deeps and Hyjal Summit: from Warcraft Logs reports of the first kills (December 9, 2026),
-- Wowhead tooltips and Deadly Boss Mods.
J.BarrowDeeps = J.BarrowDeeps or {}
J.BarrowDeeps["Chillhowl"] = {
    overview = "Chillhowl channels " .. FRIGID .. " about every 50 seconds, pulling the raid across the ice, and ends each gale with " .. SMASH .. ", which lands 11 seconds after " .. FRIGID .. " begins. Between gales he hurls " .. TOSS .. " at the raid.",
    roles = {
        tank = { "Move away with the raid when " .. FRIGID .. " begins, then pick Chillhowl back up after " .. SMASH .. ".", "Each Rime Slam adds a stack of Bitter Cold. Swap tanks when the stacks get high." },
        healer = { "Have the raid at full health before " .. SMASH .. ", 11 seconds after each " .. FRIGID .. " begins." },
        dps = { "Run away from Chillhowl as soon as " .. FRIGID .. " begins.", "Watch for " .. TOSS .. " between gales." },
    },
    overviewTree = {
        { 1, "Chillhowl", "Run away when Frigid Squall begins. Furious Smash lands 11 seconds later.", 0, 0, nil, nil, 141938 },
        { 2, "Frigid Squall", "Chillhowl channels a freezing gale for 10 seconds, pulling players within about 35 yards toward him. He casts it about every 50 seconds.", 1, 0, 1302882, nil, nil },
        { 2, "Furious Smash", "At the end of Frigid Squall, 11 seconds after the gale begins, Chillhowl smashes everyone within 20 yards for massive damage and leaves a puddle of ice that damages anyone standing in it.", 1, 16, 1304936, nil, nil },
        { 2, "Snowlder Toss", "Chillhowl hurls a giant snowball at a player. It damages and knocks back everyone within 5 yards of where it lands. Move out of the way.", 1, 0, 1302770, nil, nil },
        { 2, "Stalagmite Upheaval", "Two stalagmites travel underground toward random players and erupt, damaging them and everyone within 5 yards. The top cause of death in the fight.", 1, 16, 1302987, nil, nil },
        { 2, "Snowdrift", "Upheaved snow that deals Frost damage every 2 seconds to anyone standing on it.", 1, 0, 1305338, nil, nil },
        { 2, "Blizzard", "A blizzard about 35 yards around Chillhowl that deals Frost damage every 2 seconds for 10 seconds to everyone inside it.", 1, 4, 1311628, nil, nil },
        { 2, "Rime Slam", "Frost damage to the current target. Each hit adds a stack of Bitter Cold, increasing damage taken from Rime Slam by 2% for the rest of the fight.", 1, 1, 1302623, nil, nil },
    },
}
J.BarrowDeeps["Well of Sorrow"] = {
    overview = "The Well of Sorrow strikes three players with " .. POWER .. " about every 30 seconds, floods the raid with " .. FLOOD .. " and calls up Corrupted Tears with " .. TEARS .. " about every 40 seconds. Each Corrupted Tear leaves a puddle when it dies that clears " .. POWER .. " from a player who steps in it. The Well enrages after 5 minutes.",
    roles = {
        tank = { PRESS .. " hits you hard every 15 to 23 seconds." },
        healer = { "Heal the three players struck by " .. POWER .. "; its damage stacks.", "Prepare for " .. FLOOD .. ", which damages the whole raid." },
        dps = { "Kill the Corrupted Tears quickly when " .. TEARS .. " brings them in.", "Keep at least one player in melee range of the Well at all times, or it casts Violent Swell.", "Spread at least 8 yards apart and use Power Overwhelming's free, faster spells for as long as the healers can keep up." },
    },
    overviewTree = {
        { 1, "Well of Sorrow", "Kill the Corrupted Tears apart from each other so their puddles don't overlap. The Well enrages after 5 minutes.", 0, 0, nil, nil, 144287 },
        { 2, "Power Overwhelming", "Three random players gain a stacking effect: their spells cost no mana, rage or energy and they gain 3% haste per stack, but they also pulse growing damage to everyone within 8 yards. Cast about every 30 seconds.", 1, 4, 1311134, nil, nil },
        { 2, "Merciless Flood", "The Well floods the area, dealing heavy Frost damage to the whole raid.", 1, 4, 1293569, nil, nil },
        { 2, "Summon Tears", "Three Corrupted Tears rise from the Well about every 40 seconds. Each leaves a green puddle when it dies; a player with Power Overwhelming who steps in it loses all their stacks.", 1, 2, 1293400, nil, nil },
        { 2, "Hydraulic Press", "An instant, heavy Frost blow against the current tank.", 1, 1, 1293599, nil, nil },
        { 2, "Violent Swell", "If no one is in melee range of the Well, it casts Violent Swell about 4 times a second, dealing heavy damage to all players. Keep someone in melee range at all times.", 1, 16, 1293604, nil, nil },
    },
}

local LK = {
    UMB_SLASH = link(1295687, "Infernal Slash"),
    UMB_RAIN = link(1295719, "Rain of Chaos"),
    UMB_DOOM = link(1295704, "Mark of Doom"),
    UMB_CHAOS = link(1295767, "Mark of Chaos"),
    UMB_TCHAOS = link(1295809, "Mark of Chaos"),
    UMB_TEAR = link(1295984, "Nether Tear"),
    UMB_PHASEX = link(1296425, "Phase Explosion"),
    UMB_INFUSION = link(1296695, "Fel Infusion"),
    UMB_MIGHT = link(1295981, "Might of the Legion"),
    UMB_CAVEIN = link(1295983, "Cave In"),
    WKASSIM = link(1269048, "Assimilation"),
    WKMALIG = link(1269624, "Malignancy"),
    WKSCREECH = link(1269585, "Dreadful Screech"),
    WKTOMB = link(1269767, "Silken Tomb"),
    AGONY = link(1271868, "Writhing Agony"),
    ATTUNE = link(1304518, "Amethyst Attunement"),
    AVALANCHE = link(1291107, "Avalanche Wave"),
    BARB = link(1287976, "Serrated Barb"),
    BESEECH = link(1315307, "Beseech the Mists"),
    BITE = link(1263129, "Vicious Bite"),
    BLIGHT = link(1292328, "Ruinous Blight"),
    BLOOM = link(1313321, "Arcane Bloom"),
    BOILING = link(1328846, "Boiling Water"),
    BOLT = link(1269404, "Shrouding Bolt"),
    BOULDER = link(1291080, "Boulder Toss"),
    BREAKER = link(1322304, "Crystal Breaker"),
    CASCADE = link(1288388, "Lunar Cascade"),
    CHAINT = link(1302131, "Chain Lightning"),
    CHAINW = link(1269904, "Chain Lightning"),
    CHAOS = link(1290793, "Chaos Brand"),
    CHARGED = link(1272771, "Charged Shot"),
    CHILL = link(1289375, "Biting Chill"),
    CONVOKE = link(1269047, "Convoke the Spirits"),
    COSMIC = link(1270178, "Cosmic Wrath"),
    CRYSTALLIZE = link(1293889, "Crystallize"),
    CYCLONE = link(1289916, "Cyclone"),
    DECAY = link(1315237, "Breath of Decay"),
    DREAMFALL = link(1269045, "Dreamfall"),
    EARTH = link(1299020, "Call of the Earth"),
    ELIGHT = link(1270262, "Emerald Lightning"),
    EXPULSION = link(1305127, "Amethyst Expulsion"),
    FARROW = link(1288850, "Freezing Arrow"),
    FIRE = link(1294270, "Fiery Armaments"),
    FIXK = link(1308207, "Fixate"),
    FOG = link(1289927, "Renewing Fog"),
    FONB = link(1250320, "Force of Nature"),
    FONC = link(1281765, "Force of Nature"),
    FROST = link(1294274, "Frosted Armaments"),
    FURIOUS = link(1298962, "Furious Assault"),
    GRACE = link(1272794, "Elune's Grace"),
    HURRICANE = link(1289129, "Hurricane"),
    LACERATION = link(1269603, "Dire Laceration"),
    LAURA = link(1307007, "Lightning Aura"),
    LEAP = link(1272962, "Storm Leap"),
    LFIRE = link(1270650, "Lunar Fire"),
    LIZARD = link(1268826, "Thunder Lizard Form"),
    LMARK = link(1271351, "Lunar Mark"),
    LRAGE = link(1306794, "Lunar Rage"),
    MAUL = link(1289144, "Maul"),
    META = link(1291019, "Metamorphosis"),
    MIASMA = link(1298627, "Reeking Miasma"),
    MOONFIRE = link(1331079, "Moonfire"),
    MOURNFUL = link(1306438, "Mournful Blow"),
    MULTI = link(1288961, "Multi-Shot"),
    MYCOSIS = link(1258747, "Mycosis"),
    NAGONY = link(1270257, "Rootbound Agony"),
    PARMOR = link(1288908, "Pierce Armor"),
    PIERCE = link(1292327, "Dreadful Pierce"),
    POSSESSION = link(1287664, "Unstable Possession"),
    PULSE = link(1305867, "Geode Pulse"),
    PUTRID = link(1258277, "Putrid Strike"),
    PWAIL = link(1287735, "Piercing Wail"),
    RAIN = link(1272606, "Rain of Arrows"),
    RAVEN = link(1268774, "Dread Raven Form"),
    RBREATH = link(1258572, "Rotting Breath"),
    REJUV = link(1280564, "Rejuvenation"),
    REND = link(1291146, "Phasic Rend"),
    RESURGENCE = link(1302496, "Totemic Resurgence"),
    RICOCHET = link(1272758, "Ricochet"),
    RIP = link(1289141, "Rip"),
    ROAR = link(1289145, "Empowering Roar"),
    ROOTS = link(1250381, "Entangling Roots"),
    RUIN = link(1272973, "Ruination"),
    RUPTURE = link(1272982, "Rupture"),
    SCREAM = link(1263086, "Boiling Scream"),
    SHRIEK = link(1269546, "Shriek"),
    SING = link(1293989, "Singularity"),
    SLAM = link(1269868, "Savage Slam"),
    SLASH = link(1250494, "Wild Slash"),
    SPIDER = link(1268815, "Spider Form"),
    SPIT = link(1263726, "Rotting Spit"),
    SPORE = link(1315458, "Spore Explosion"),
    STARFALL = link(1286114, "Starfall"),
    STARSURGE = link(1280472, "Starsurge"),
    STRENGTH = link(1307848, "Strength of the Moon"),
    SUMMON = link(1298801, "Summon Totem"),
    SWARM = link(1289133, "Mass Insect Swarm"),
    TETHER = link(1270498, "Soul Tether"),
    THORNS = link(1330887, "Thorns Aura"),
    TORTURED = link(1289435, "Tortured Mind"),
    TRANQ = link(1280634, "Tranquility"),
    UDREAM = link(1270643, "Unstable Dream"),
    UFIRE = link(1270651, "Umbral Fire"),
    UMARK = link(1271352, "Umbral Mark"),
    UNSTABLE = link(1306262, "Unstable Amethyst"),
    VENT = link(1289433, "Shadow Vent"),
    VIGOR = link(1270187, "Soul Vigor"),
    WAIL = link(1271848, "Gruesome Wail"),
    WAKING = link(1270648, "Dreamless Waking"),
    WATERS = link(1301177, "Crushing Waters"),
    WILD = link(1269150, "Wild Form"),
    WRATH = link(1250387, "Heaven's Wrath"),
}
J.BarrowDeeps = J.BarrowDeeps or {}
J.BarrowDeeps["Khalith the Dreadspinner"] = {
    overview = "Khalith fights alongside Broodweaver Arrax. Arrax strikes its target with " .. LK.PIERCE .. " and spreads " .. LK.BLIGHT .. " across the whole raid, while Khalith fixates on players with " .. LK.FIXK .. " and chases them.",
    roles = {
        tank = { "Arrax's " .. LK.PIERCE .. " hits its target very hard." },
        healer = { LK.BLIGHT .. " damages the whole raid and leaves a lingering poison. It is the largest source of damage in the fight.", "Dispel the poison from Ruinous Blight, starting with the players lowest on health." },
        dps = { "If Khalith fixates on you with " .. LK.FIXK .. ", keep moving away from it.", "Kill both bosses at the same time, or Arrax first. Keep Khalith slowed and close to Arrax so both can be cleaved." },
    },
    overviewTree = {
        { 1, "Khalith the Dreadspinner", "Fixates on players and chases them.", 0, 0, nil, nil, 144154 },
        { 2, "Fixate", "Khalith fixates on a random player for 20 seconds and chases them. If she reaches them, she casts Coiled Gallows. A new target is chosen about 1 second after each Fixate ends.", 1, 2, 1308207, nil, nil },
        { 2, "Coiled Gallows", "After a 4-second cast, Khalith wraps the player she reaches in a web that incapacitates them. Kill the web to free them.", 1, 2, 1308194, nil, nil },
        { 2, "Enrage", "If Broodweaver Arrax dies first, Khalith enrages, gaining 500% attack speed.", 1, 16, 1311115, nil, nil },
        { 1, "Broodweaver Arrax", "Khalith's broodweaver. It attacks its target and poisons the raid.", 0, 0, nil, nil, 146609 },
        { 2, "Dreadful Pierce", "A 2-second cast that deals heavy Physical damage to the tank, about every 13 to 17 seconds.", 1, 1, 1292327, nil, nil },
        { 2, "Ruinous Blight", "Inflicts Nature damage to all players and leaves a poison that deals Nature damage every 3 seconds. Cast about every 25 seconds. The poison can be dispelled.", 1, 4, 1292328, nil, nil },
        { 2, "Berserk", "If Khalith dies first, Arrax goes berserk, gaining 150% attack speed.", 1, 16, 26662, nil, nil },
    },
}
J.BarrowDeeps = J.BarrowDeeps or {}
J.BarrowDeeps["Amethrax"] = {
    overview = "Amethrax attunes to nearby amethyst crystals with " .. LK.ATTUNE .. " and later releases the stored energy with " .. LK.EXPULSION .. ". " .. LK.PULSE .. " blasts the raid and keeps burning, and " .. LK.BREAKER .. " punches a cone in front of Amethrax, knocking back everyone struck.",
    roles = {
        tank = { "Keep Amethrax facing away from the raid. " .. LK.BREAKER .. " hits a cone and knocks back everyone in it.", "Tank Amethrax against the wall. Swap tanks after the first Crystal Breaker; because it resets threat, the other tank must taunt right away." },
        healer = { LK.PULSE .. " deals an initial blast and then damage over time to the raid. Watch for " .. LK.UNSTABLE .. " on players too." },
        dps = { "Never stand in front of Amethrax, where " .. LK.BREAKER .. " lands." },
    },
    overviewTree = {
        { 1, "Amethrax", "Amethrax repeats a cycle of about 60 seconds: Geode Pulse twice, Amethyst Attunement, Crystal Breaker three times, then Amethyst Expulsion.", 0, 0, nil, nil, 144670 },
        { 2, "Amethyst Attunement", "Amethrax draws in the small amethyst crystals around the room, forming a large Unstable Amethyst.", 1, 0, 1304518, nil, nil },
        { 2, "Amethyst Expulsion", "Small amethysts burst out of Amethrax and fill the room, forming a large Unstable Amethyst.", 1, 16, 1305127, nil, nil },
        { 2, "Geode Pulse", "Cast twice, about 12 seconds apart. An initial blast of Arcane damage to all players, followed by Arcane damage over 5 seconds.", 1, 4, 1305867, nil, nil },
        { 2, "Crystal Breaker", "A massive crystalline punch that deals heavy Physical damage in a cone, knocks back all targets struck and resets the tank's threat. Each hit adds Jagged Wounds, increasing damage taken from Crystal Breaker by 50% for 15 seconds.", 1, 1, 1322304, nil, nil },
        { 2, "Unstable Amethyst", "Forms about 4 seconds after each Amethyst Attunement and Amethyst Expulsion, dealing heavy Arcane damage every second to nearby players. Move the raid clockwise around the room to stay clear of each new one.", 1, 0, 1306262, nil, nil },
    },
}
J.BarrowDeeps = J.BarrowDeeps or {}
J.BarrowDeeps["Elder Tangleclaw"] = {
    overview = "Elder Tangleclaw uses " .. LK.SUMMON .. " to call two elemental totems at a time and casts " .. LK.CHAINT .. " at the raid. Each totem has its own effect, so destroy them quickly. When he reaches 30% health, " .. LK.RESURGENCE .. " brings back every missing totem and fully heals the active ones.",
    roles = {
        tank = { "The Wind Totem's " .. LK.FURIOUS .. " makes Tangleclaw attack faster with every swing. Destroying the totem resets it." },
        healer = { LK.CHAINT .. " jumps between up to 5 players, so keep the raid spread. The Water Totem's " .. LK.WATERS .. " traps a player in a bubble that must be destroyed." },
        dps = { "Destroy the totems as soon as they appear, especially the Earth Totem, which keeps calling Earthen Rumblers with " .. LK.EARTH .. ".", "Kill order: a healer trapped in Crushing Waters, then the Fire, Wind, Water and Earth Totems. Totems can only be hit by single-target attacks." },
    },
    overviewTree = {
        { 1, "Elder Tangleclaw", "Elder Tangleclaw is an ancient shaman of the Barrow Deeps who calls on the elements through his totems.", 0, 0, nil, nil, 145087 },
        { 0, "Stage One: The Elder's Totems", "Elder Tangleclaw fights with two elemental totems at a time. Destroy them quickly.", 1, 0, nil, nil, nil },
        { 2, "Summon Totem", "About 14 seconds into the fight and every 43 to 52 seconds after, Elder Tangleclaw summons 2 or 3 totems.", 2, 2, 1298801, nil, nil },
        { 2, "Chain Lightning", "A bolt of lightning that leaps to nearby targets, hitting up to 5 players. Cast about every 12 to 16 seconds.", 2, 4, 1302131, nil, nil },
        { 1, "Earth Totem", "Summons Earthen Rumblers until it is destroyed.", 2, 0, nil, nil, nil },
        { 2, "Call of the Earth", "Summons 4 Earthen Rumblers, then another every 5 seconds until the totem is destroyed. The Rumblers die with the totem.", 3, 2, 1299020, nil, nil },
        { 1, "Fire Totem", "Bursts into flame, damaging the whole raid.", 2, 0, nil, nil, nil },
        { 2, "Flame Nova", "Every 3 seconds the totem bursts into flame, damaging all players. Each burst adds a stack of Kindling Flame, increasing the damage of Flame Nova by 20%.", 3, 4, 1298920, nil, nil },
        { 1, "Water Totem", "Traps a player in a damaging bubble.", 2, 0, nil, nil, nil },
        { 2, "Crushing Waters", "Encases a player in a bubble of water that deals Frost damage until it is destroyed. It can outlast the totem.", 3, 2, 1301177, nil, nil },
        { 1, "Wind Totem", "Speeds up Elder Tangleclaw's melee attacks.", 2, 0, nil, nil, nil },
        { 2, "Furious Assault", "Each of Elder Tangleclaw's melee attacks increases his attack speed by 10%. Destroying the totem resets the effect.", 3, 1, 1298962, nil, nil },
        { 0, "Stage Two: Totemic Resurgence", "At 30% health Elder Tangleclaw places all 4 totems at once and fully heals any that are still up. Have cooldowns ready. Afterwards he goes back to summoning 2 totems at a time.", 1, 0, nil, nil, nil },
        { 2, "Totemic Resurgence", "At 30% health, Elder Tangleclaw summons a totem of each missing element and fully heals all active totems.", 2, 16, 1302496, nil, nil },
    },
}
J.BarrowDeeps["Ravus and Darlissa"] = {
    overview = "Ravus and Darlissa share their health and abilities. If they stand near each other, or a player charmed by Primal Attraction reaches one of them, they become Love Crazed. Both bosses hit their tanks with Ravish, pulse Passion Nova and mark players with Out With a Bang, whose pools of Wicked Discharge fill the room as the fight goes on.",
    roles = {
        tank = { "Tank Ravus and Darlissa far apart, or both become Love Crazed. Use defensive cooldowns for Ravish." },
        healer = { "Top the raid up before Passion Nova, and heal players right after they are freed from Primal Attraction." },
        dps = { "When a player is charmed by Primal Attraction, switch to them and bring them down to half health to free them before they reach a boss. Charmed players can be stunned and slowed.", "If Out With a Bang is on you, drop it at the edge of the room, away from the raid." },
    },
    overviewTree = {
        { 1, "Ravus", "A sayaad who shares his health and abilities with Darlissa.", 0, 0, nil, nil, 105317 },
        { 2, "Primal Attraction", "About 25 seconds into the fight and every 40 seconds after, each boss charms a player, usually the one farthest away, who walks toward the boss. Bring them down to 50% health to free them. If they arrive, they die and the boss becomes Love Crazed.", 1, 16, 1292375, nil, nil },
        { 2, "Love Crazed", "Increases attack speed by 50% and Physical damage. Gained when Ravus and Darlissa stand near each other, or when a charmed player reaches one of them.", 1, 1, 1309016, nil, nil },
        { 2, "Ravish", "Massive Physical damage to the tank.", 1, 1, 1292465, nil, nil },
        { 2, "Passion Nova", "Shadow damage to all players within 30 yards.", 1, 4, 1293180, nil, nil },
        { 2, "Out With a Bang", "About 16 seconds into the fight and every 30 seconds after, marks 2 players. After 6 seconds they deal Shadow damage to everyone within 15 yards and leave a pool of Wicked Discharge. Drop it at the edge of the room.", 1, 16, 1292397, nil, nil },
        { 2, "Wicked Discharge", "A pool of shadow left by Out With a Bang that deals Shadow damage every second to anyone in it. The pools fill the room as the fight goes on.", 1, 0, 1292412, nil, nil },
        { 1, "Darlissa", "A sayaad who shares her health and abilities with Ravus.", 0, 0, nil, nil, 2834 },
    },
}
J.BarrowDeeps["Del'lynar Songwood"] = {
    overview = "Del'lynar launches Arcane Orb at his tank, and every player the orb hits on the way reduces the damage it deals to the raid. After every two orbs, Inexorable Advance carries him and his four Arcane Images across the room, leaving puddles behind. The images channel Arcane Cascade, and Runic Tempest turns a player into a source of Arcane damage. At 10% health he stuns everyone with Time Stop and leaves through a portal, ending the fight.",
    roles = {
        tank = { "Swap tanks after each Arcane Orb so the other group soaks the next one, and move Del'lynar away from his Arcane Images while they channel Arcane Cascade." },
        healer = { "Players who soak Arcane Orb take 500% more damage from the next orb for 30 seconds, so the two groups take turns." },
        dps = { "Split the raid into two groups that take turns standing between the orb and its tank.", "When Inexorable Advance begins, run to the opposite side of the room. Move away from the raid with Runic Tempest." },
    },
    overviewTree = {
        { 1, "Del'lynar Songwood", "A mage who fights alongside four Arcane Images of himself.", 0, 0, nil, nil, 142070 },
        { 2, "Arcane Orb", "A 3.5-second cast, in pairs about 21 to 23 seconds apart. An orb flies at Del'lynar's tank and damages the whole raid when it arrives. Each player it hits on the way, up to 3, reduces that damage and gains Arcane Vulnerability.", 1, 16, 1295752, nil, nil },
        { 2, "Arcane Vulnerability", "Increases damage taken from Arcane Orb by 500% for 30 seconds.", 1, 0, 1298674, nil, nil },
        { 2, "Runic Tempest", "A rune on a player for 12 seconds that deals Arcane damage to them and everyone within 5 yards. Move away from the raid.", 1, 0, 1296873, nil, nil },
        { 2, "Inexorable Advance", "After every two Arcane Orbs, Del'lynar and his images teleport to one side of the room and sweep about three quarters of the way across it, dealing heavy Arcane damage and leaving Overflowing Mana behind. Run to the far side.", 1, 16, 1296945, nil, nil },
        { 2, "Overflowing Mana", "An area of arcane essence that lasts 6 seconds and deals Arcane damage every half second to anyone in it.", 1, 0, 1297904, nil, nil },
        { 2, "Time Stop", "At 10% health Del'lynar stuns all players for 12 seconds, then leaves through a portal, ending the fight.", 1, 0, 1297966, nil, nil },
        { 1, "Arcane Image", "Four images of Del'lynar. After each Arcane Cascade they dash to a random player and channel again.", 0, 0, nil, nil, nil },
        { 2, "Arcane Cascade", "Each image releases a blast every 2 seconds for 24 seconds, dealing Arcane damage to players within 8 yards. Keep away from the images.", 1, 0, 1295636, nil, nil },
    },
}
J.BarrowDeeps["Sonya Darkhallow"] = {
    overview = "Sonya fights in four stages, with intermissions at 75%, 50% and 25% health. Throughout, she kicks her tank away with Forceful Kick, follows up with Shadow Strike, and blinks to players to throw Fan of Knives. Each intermission shrouds the room in Enveloping Shadows for 22 seconds while she ambushes players with Shadow Barrage. Guardian Effigies join with Mark of the Raven, and in the last stage she calls an Avatar of Vengeance.",
    roles = {
        tank = { "Tank Sonya near a wall for Forceful Kick, and taunt right after Shadow Strike, which removes 95% of the tank's armor for 14 seconds.", "In the last stage, tank Sonya and the Avatar of Vengeance next to each other and swap after each Shadow Strike." },
        healer = { "Fan of Knives leaves a bleed on everyone near Sonya. During intermissions everyone takes Shadow damage every second." },
        dps = { "Ranged spread out for Fan of Knives.", "During intermissions, move out of Shadow Barrage, avoid Trap of Night and stay out of Shadow Pools, which remain for the rest of the fight.", "Kill the Avatar of Vengeance quickly; Sonya takes 99% less damage while it lives." },
    },
    overviewTree = {
        { 1, "Sonya Darkhallow", "The Warden of the Barrow Deeps.", 0, 0, nil, nil, 142071 },
        { 0, "Stage One", "Sonya fights alone until 75% health.", 1, 0, nil, nil, nil },
        { 2, "Forceful Kick", "A kick that knocks the tank back, about every 20 seconds. Shadow Strike follows right after.", 2, 1, 1292753, nil, nil },
        { 2, "Shadow Strike", "Shadow damage to the tank and more every 2 seconds, with 25% slower movement and 95% less armor for 14 seconds. Taunt right away.", 2, 1, 1292387, nil, nil },
        { 2, "Fan of Knives", "About every 30 seconds Sonya blinks to a player, usually one out of melee range, and throws knives that deal Physical damage around her and leave a bleed for 15 seconds. Stay spread.", 2, 4, 1292396, nil, nil },
        { 0, "Intermissions", "At 75%, 50% and 25% health, Sonya shrouds the room in shadow for 22 seconds.", 1, 0, nil, nil, nil },
        { 2, "Enveloping Shadows", "A 3-second cast that shrouds the room in shadow for 22 seconds. Everyone takes Shadow damage every second, and it is hard to see.", 2, 16, 1292989, nil, nil },
        { 2, "Shadow Barrage", "Three times, about 6 seconds apart, Sonya teleports to a player and throws knives that deal heavy Shadow damage, knock players back and leave a Shadow Pool.", 2, 16, 1305053, nil, nil },
        { 2, "Shadow Pool", "A pool of shadow that deals Shadow damage every second to anyone in it. The pools remain for the rest of the fight.", 2, 0, 1305343, nil, nil },
        { 2, "Trap of Night", "Traps placed around the room. Stepping in one roots you and nearby allies for 6 seconds.", 2, 16, 1305350, nil, nil },
        { 0, "Stages Two and Three", "After the first intermission a Guardian Effigy joins the fight, and after the second there are two.", 1, 0, nil, nil, nil },
        { 2, "Mark of the Raven", "A Guardian Effigy fixes a beam on a random player that follows them and damages anyone in it. Lead it away from the raid.", 2, 0, 1310753, nil, nil },
        { 0, "Stage Four", "After the last intermission, Sonya calls an Avatar of Vengeance.", 1, 0, nil, nil, nil },
        { 2, "Avatar of Vengeance", "Sonya stuns herself for 5 seconds, gains Physical damage for the rest of the fight and summons the Avatar of Vengeance. She takes 99% less damage while it lives.", 2, 16, 1285610, nil, nil },
        { 2, "Shadow Sphere", "While the Avatar lives, unkillable Spirits of Vengeance fire orbs of Shadow damage that grow stronger over time.", 2, 0, 1292604, nil, nil },
    },
}
J.BarrowDeeps["Umbrinoth"] = {
    overview = "Umbrinoth is a race against his Berserk at 8 minutes 30 seconds and a heavy healing check. He hits the raid with " .. LK.UMB_SLASH .. " and " .. LK.UMB_RAIN .. ", and every 40 seconds casts " .. LK.UMB_DOOM .. " and two " .. LK.UMB_CHAOS .. " at once. At 80%, 60%, 40% and 20% health " .. LK.UMB_TEAR .. " opens a portal: first Fel Imps, then an Enraged Felguard, then Felhunters that channel " .. LK.UMB_INFUSION .. " on him, and at 20% all three at once while " .. LK.UMB_MIGHT .. " speeds up his attacks.",
    roles = {
        tank = { "Stay closest to Umbrinoth to take " .. LK.UMB_DOOM .. ", and move a short way from the raid before it is dispelled. Keep moving with your " .. LK.UMB_TCHAOS .. " so its Legion Flame stays away from the raid.", "Aim " .. LK.UMB_SLASH .. " at the raid so everyone shares the damage. Pick up the Fel Imps and Felhunters as soon as they spawn, and use defensive cooldowns before " .. LK.UMB_CAVEIN .. "." },
        healer = { "Top the raid up before " .. LK.UMB_SLASH .. " and " .. LK.UMB_RAIN .. ", and the tank before " .. LK.UMB_CAVEIN .. " finishes casting.", "Dispel " .. LK.UMB_DOOM .. " only once its target is away from the raid. Save healing cooldowns for 20% health, when all three portals open." },
        dps = { "Loosely stack with the raid to share " .. LK.UMB_SLASH .. ". If you get the random " .. LK.UMB_CHAOS .. ", move to a corner or the south edge of the room so its Infernal stays out of the way.", "Interrupt " .. LK.UMB_PHASEX .. " or move away. A ranged player kites the Enraged Felguard while everyone slows, stuns and kills it. Stun the Felhunters at 40% and 20% to break " .. LK.UMB_INFUSION .. ".", "From 20% health, focus Umbrinoth to kill him before his Berserk at 8 minutes 30 seconds." },
    },
    overviewTree = {
        { 1, "Umbrinoth", "Umbrinoth is a demon of the Burning Legion hidden in the Barrow Deeps, and its hardest encounter. He appears when Sonya Darkhallow is resurrected after her defeat.", 0, 0, nil, nil, 144614 },
        { 2, "Infernal Slash", "About every 20 seconds Umbrinoth slashes a 100-yard cone in front of him. The damage is split between everyone hit, and they take 50% more damage from Infernal Slash for 20 seconds.", 1, 1, 1295687, nil, nil },
        { 2, "Rain of Chaos", "Fel fire rains from the ceiling, dealing heavy damage to all players every half second for 6 seconds.", 1, 4, 1295719, nil, nil },
        { 2, "Mark of Doom", "About 15 seconds into the fight and every 40 seconds after, a 10-second curse on the player closest to Umbrinoth. It kills them when it expires; if it is dispelled, it deals heavy damage to everyone within 3 yards.", 1, 16, 1295704, nil, nil },
        { 2, "Mark of Chaos", "Cast together with Mark of Doom. The tank leaves a pool of Legion Flame every second for 10 seconds.", 1, 1, 1295809, nil, nil },
        { 2, "Mark of Chaos", "Cast together with Mark of Doom on a random player for 10 seconds. When it ends or is dispelled, an Infernal appears on them and casts Hellfire on everyone within 10 yards for the rest of the fight.", 1, 2, 1295767, nil, nil },
        { 2, "Cave In", "A 4-second cast that stuns all players for 2 seconds.", 1, 4, 1295983, nil, nil },
        { 2, "Berserk", "After 8 minutes 30 seconds Umbrinoth's attack speed increases by 150% and his attacks hit much harder.", 1, 16, 1289125, nil, nil },
        { 0, "Nether Tears", "At 80%, 60%, 40% and 20% health Umbrinoth casts Nether Tear, opening a portal that brings in more demons.", 0, 0, nil, nil, nil },
        { 2, "Nether Tear", "At 80% two waves of six Fel Imps arrive, at 60% an Enraged Felguard, and at 40% four Felhunters. At 20% all three portals open again at once.", 1, 0, 1295984, nil, nil },
        { 1, "Fel Imp", "Imps that cast Fel Blast at their target. When low on health they teleport and cast Phase Explosion.", 1, 0, nil, nil, nil },
        { 2, "Phase Explosion", "A 1.5-second cast that can be interrupted, dealing heavy damage to players within 10 yards.", 2, 16, 1296425, nil, nil },
        { 1, "Enraged Felguard", "Hits very hard in melee. It is stunned for 3 seconds when it appears and can be slowed and stunned. A ranged player should kite it while the raid kills it.", 1, 16, nil, nil, nil },
        { 1, "Felhunter", "Four Felhunters that channel Fel Infusion on Umbrinoth.", 1, 0, nil, nil, nil },
        { 2, "Fel Infusion", "Each channel reduces the damage Umbrinoth takes by 15% and heals him periodically. Stun the Felhunters to break it.", 2, 18, 1296695, nil, nil },
        { 2, "Might of the Legion", "At 20% health Umbrinoth's attack speed increases by 15% for the rest of the fight.", 1, 1, 1295981, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Bandalar"] = {
    overview = "Bandalar cleaves the area in front of him with " .. LK.SLASH .. " and primes players with " .. LK.WRATH .. ", which explodes on them and nearby allies after 5 seconds. He also roots players with " .. LK.ROOTS .. " and calls Treants with " .. LK.FONB .. ". His " .. LK.THORNS .. " damages everyone who attacks him in melee.",
    roles = {
        tank = { "Face Bandalar away from the raid. " .. LK.SLASH .. " hits everyone in a cone." },
        healer = { LK.THORNS .. " is the largest source of damage on the raid, so melee need steady healing.", "Healers draw the Treants' threat when they appear, until the off-tanks pick them up." },
        dps = { "Move away from other players when " .. LK.WRATH .. " is on you. It explodes after 5 seconds." },
    },
    overviewTree = {
        { 1, "Bandalar", "Bandalar, Summit Guardian, stands watch at the foot of Hyjal Summit and is the first to test those who climb toward Nordrassil.", 0, 0, nil, nil, 136071 },
        { 2, "Wild Slash", "Deals heavy Nature damage to all targets in a cone, about every 20 seconds.", 1, 1, 1250494, nil, nil },
        { 2, "Heaven's Wrath", "Primes 3 players for 6 seconds, then explodes on them and everyone within 10 yards.", 1, 16, 1250387, nil, nil },
        { 2, "Entangling Roots", "Roots a player in place for 9 seconds. This Magic effect comes about 3 seconds before Heaven's Wrath, so dispel it quickly.", 1, 0, 1250381, nil, nil },
        { 2, "Force of Nature", "About 20 seconds into the fight and every minute after, Bandalar channels Force of Nature, calling 7 Treants with about 30,000 health. Off-tanks bring them to the boss so they can be killed together.", 1, 2, 1250320, nil, nil },
        { 2, "Thorns Aura", "Magical thorns deal Nature damage to anyone who attacks Bandalar in melee.", 1, 4, 1330887, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Ancient of Decay"] = {
    overview = "The Ancient of Decay spreads " .. LK.MYCOSIS .. " through the raid, strikes the tank with " .. LK.PUTRID .. " and breathes " .. LK.RBREATH .. ". Fungus grows during the fight and bursts with " .. LK.SPORE .. ".",
    roles = {
        tank = { LK.PUTRID .. " and " .. LK.RBREATH .. " hit you. Keep the Ancient facing away from the raid.", "Swap tanks every 1 or 2 stacks of Rotting Breath." },
        healer = { LK.MYCOSIS .. " is the largest source of damage in the fight." },
        dps = { "Stay away from Fungus before it bursts with " .. LK.SPORE .. ".", "Only get Mycosis dispelled in an agreed spot away from the raid, or the mushroom patches will fill the room." },
    },
    overviewTree = {
        { 1, "Ancient of Decay", "The Ancient of Decay is a once-noble ancient twisted by rot, spreading fungus wherever it walks.", 0, 0, nil, nil, 137771 },
        { 2, "Mycosis", "A Disease placed on 2 players every 10 to 15 seconds that deals Nature damage every second. When it is removed, it leaves a patch of mushrooms that applies Spore-Scarred. The largest source of damage in the fight.", 1, 4, 1258747, nil, nil },
        { 2, "Spore-Scarred", "Each stack increases Nature damage taken by 20%. Stay out of the mushroom patches left behind by Mycosis.", 1, 0, 1258753, nil, nil },
        { 2, "Putrefaction", "An 8-second channel that grows Fungi around the room. Each Fungus casts Spore Explosion 5 seconds later.", 1, 16, 1258974, nil, nil },
        { 2, "Putrid Strike", "A heavy Physical strike against the tank, about every 10 to 15 seconds.", 1, 1, 1258277, nil, nil },
        { 2, "Rotting Breath", "The Ancient breathes rot on players in front of it, reducing healing taken by 25% for 30 seconds. Stacks.", 1, 1, 1258572, nil, nil },
        { 1, "Fungus", "Bursts with Spore Explosion, damaging nearby players.", 0, 0, nil, nil, nil },
        { 2, "Spore Explosion", "The Fungus bursts, damaging nearby players.", 1, 16, 1315458, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Time-Lost Battalion"] = {
    overview = "Three commanders fight together with waves of time-lost soldiers. Basaltus throws boulders with " .. LK.BOULDER .. " and launches the raid with " .. LK.AVALANCHE .. ", Vaelorian becomes a demon with " .. LK.META .. " and brands players with " .. LK.CHAOS .. ", and Astraea fills the area with " .. LK.BLOOM .. ".",
    roles = {
        tank = { "Astraea's " .. LK.REND .. " builds unstable energy on her target, and Basaltus's " .. LK.BOULDER .. " knocks players back.", "Put your strongest tank on Basaltus, who hits the hardest." },
        healer = { LK.AVALANCHE .. " hits the whole raid at once, and " .. LK.CHAOS .. " burns its target every second.", "Astraea's turn brings the most raid damage. Dispel Fel Kindling and remove Curse of the Mountain quickly." },
        dps = { "Move out of the fel fire left by " .. LK.CHAOS .. " and out of " .. LK.BLOOM .. ".", "Ignore a commander that has just joined until the previous one reaches 40% health and leaves." },
    },
    overviewTree = {
        { 0, "Stage One: The First Rotation", "Vaelorian fights first. When a commander reaches 50% health the next one joins, and at 40% health the first one leaves: Vaelorian, then Basaltus, then Astraea.", 0, 0, nil, nil, nil },
        { 1, "Vaelorian", "Transforms into a demon and brands players with fel fire.", 1, 0, nil, nil, 136165 },
        { 2, "Metamorphosis", "Vaelorian becomes a demon for 10 seconds and casts Chaotic Attack at random players. When it ends his threat is wiped, so taunt him back.", 2, 16, 1291019, nil, nil },
        { 2, "Chaos Brand", "Brands the tank with Fire damage every second for 8 seconds, leaving patches of fel fire wherever they stand. Keep moving while it lasts.", 2, 4, 1290793, nil, nil },
        { 2, "Fel Kindling", "Engulfs 5 players in flame, damaging them and everyone near them. It is a Magic effect, so dispel it quickly.", 2, 0, 1290729, nil, nil },
        { 2, "Chaotic Attack", "A barrage of chaotic missiles that hits random players and everyone within 10 yards of them. Stay spread.", 2, 0, 1294592, nil, nil },
        { 1, "Basaltus", "Throws boulders and shakes the ground.", 1, 0, nil, nil, 136166 },
        { 2, "Boulder Toss", "Hurls a boulder in the direction Basaltus faces, dealing massive damage to anyone in its path.", 2, 0, 1291080, nil, nil },
        { 2, "Avalanche Wave", "Basaltus stomps the ground, damaging all players and launching them into the air.", 2, 4, 1291107, nil, nil },
        { 2, "Curse of the Mountain", "Roots a player for 10 seconds and inflicts Shadow damage every 2 seconds. It usually comes right before Boulder Toss, so remove the curse quickly.", 2, 0, 1313152, nil, nil },
        { 1, "Astraea", "Shields herself and calls Arcane Blooms.", 1, 0, nil, nil, 142976 },
        { 2, "Phasic Rend", "Arcane damage over time on the tank. When it ends, it deals Arcane damage to the whole raid. Stacks.", 2, 1, 1291146, nil, nil },
        { 2, "Prismatic Aegis", "Astraea shields herself with a large absorb shield that deals Arcane damage to the whole raid every few seconds until it is broken. Avoid the arcane orbs that appear.", 2, 2, 1291148, nil, nil },
        { 2, "Arcane Bloom", "Deals Arcane damage to a player until it is dispelled or runs out, then explodes, damaging nearby players. Move away from the raid before it is dispelled.", 2, 0, 1313321, nil, nil },
        { 0, "Stage Two: The Second Rotation", "Vaelorian returns when Astraea reaches 50% health, and the rotation repeats. This time each commander calls in the next at 10% health and is defeated at 0%.", 0, 0, nil, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Sylvestris Dusksong"] = {
    overview = "Sylvestris fires " .. LK.CHARGED .. " at her target, " .. LK.RICOCHET .. " through the raid and " .. LK.RAIN .. " on a random player, while her hippogryph Stormwraith leaps at players with " .. LK.LEAP .. ", curses them with " .. LK.RUIN .. " and crackles with " .. LK.LAURA .. ". " .. LK.GRACE .. " reduces damage taken by 99%, so switch targets while it is active.",
    roles = {
        tank = { LK.CHARGED .. " and " .. LK.RUPTURE .. " hit hard. Use defensive cooldowns.", "Taunt during each Charged Shot so Sylvestris doesn't turn on the raid. In the last stage each tank takes one boss, and you swap after Charged Shot." },
        healer = { LK.RUIN .. " deals heavy damage 15 seconds after it is applied. Top up its target.", "Remove Ruination from all 5 players right away. Lightning Aura in the last stage can be healed through." },
        dps = { "Move out of " .. LK.RAIN .. " and stay spread to limit " .. LK.RICOCHET .. ".", "Ranged spread at least 11 yards apart, and melee split into two groups at maximum range." },
    },
    overviewTree = {
        { 0, "Stage One: Sylvestris", "Sylvestris fights alone until she reaches 80% health. She and Stormwraith share a health pool.", 0, 0, nil, nil, nil },
        { 1, "Sylvestris Dusksong", "Fires arrows at the raid from range.", 1, 0, nil, nil, 140306 },
        { 2, "Charged Shot", "A 4-second cast that deals heavy Physical damage to the current target, knocks them back and wipes their threat. Cast about every 17 to 22 seconds.", 2, 1, 1272771, nil, nil },
        { 2, "Ricochet", "An arrow that bounces between nearby players, hitting up to 20 targets. Stay spread.", 2, 0, 1272758, nil, nil },
        { 2, "Rain of Arrows", "Arrows rain down at a random player's location for 20 seconds, dealing heavy Physical damage every second. Move out of it.", 2, 0, 1272606, nil, nil },
        { 2, "Elune's Grace", "At 80% health Elune blesses Sylvestris, reducing all damage she takes by 99% until Stormwraith reaches 60% health.", 2, 2, 1272794, nil, nil },
        { 0, "Stage Two: Stormwraith", "At 80% health Elune's Grace protects Sylvestris and Stormwraith joins the fight until 60% health.", 0, 0, nil, nil, nil },
        { 1, "Stormwraith", "Sylvestris' hippogryph. It leaps at players and curses them.", 1, 0, nil, nil, 140324 },
        { 2, "Storm Leap", "Leaps to a player, dealing Nature damage and slowing everyone within 10 yards by 30%.", 2, 0, 1272962, nil, nil },
        { 2, "Ruination", "Curses 5 players about every 30 to 35 seconds. After 15 seconds it deals heavy Shadow damage that is usually fatal, so remove the curse right away.", 2, 4, 1272973, nil, nil },
        { 2, "Rupture", "Causes the tank to bleed every second for 10 seconds. Stacks; swap tanks every 2 or 3 stacks.", 2, 1, 1272982, nil, nil },
        { 0, "Stage Three: Sylvestris and Stormwraith", "At 60% health Sylvestris mounts Stormwraith, Elune's Grace is removed and they fight together with all of their abilities.", 0, 0, nil, nil, nil },
        { 2, "Lightning Aura", "Lightning crackles around Stormwraith, damaging players within 10 yards several times per second.", 2, 0, 1307007, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Old Gloomlurker"] = {
    overview = "Old Gloomlurker damages the whole raid with " .. LK.WAIL .. " and summons Mist-Forgotten Horrors with " .. LK.BESEECH .. ", which afflict players with " .. LK.AGONY .. ". " .. LK.MOURNFUL .. " knocks back the tank and wipes its threat.",
    roles = {
        tank = { "Keep Old Gloomlurker away from the Mist-Forgotten Horror: " .. LK.FOG .. " heals the Horror for 10% of its health every second while the boss is near. " .. LK.MOURNFUL .. " resets your threat, so the other tank must taunt right away." },
        healer = { LK.WAIL .. " and " .. LK.AGONY .. " cause most of the raid's damage." },
        dps = { "Kill the Mist-Forgotten Horrors summoned by " .. LK.BESEECH .. " quickly.", "Use raid markers to call out where each Mist-Forgotten Horror appears, since the mist hides it from far away." },
    },
    overviewTree = {
        { 1, "Old Gloomlurker", "Old Gloomlurker haunts the misty hollows of Hyjal, calling forgotten horrors out of the fog.", 0, 0, nil, nil, 140148 },
        { 2, "Unnerving Mist", "Shrouds all players in mist for the whole fight, so they cannot see anything 23 or more yards away. Mark the edges of the room to find the Horrors.", 1, 0, 1271816, nil, nil },
        { 2, "Gruesome Wail", "Inflicts Physical damage to all players within 30 yards, about every 20 seconds. Armor reduces it.", 1, 4, 1271848, nil, nil },
        { 2, "Mournful Blow", "Knocks the target back and reduces its threat to zero.", 1, 1, 1306438, nil, nil },
        { 2, "Beseech the Mists", "About 30 seconds into the fight and every 45 seconds after, summons a Mist-Forgotten Horror somewhere within 50 yards. It pulses Writhing Agony on the raid until it dies. Send a separate group to kill it.", 1, 2, 1315307, nil, nil },
        { 1, "Mist-Forgotten Horror", "Summoned from the mists. It does not need to be tanked, and it afflicts the raid with Writhing Agony until it is killed.", 0, 0, nil, nil, nil },
        { 2, "Writhing Agony", "Conjures the power of mist, dealing Nature damage every 3 seconds.", 1, 4, 1271868, nil, nil },
        { 2, "Renewing Fog", "The Mist-Forgotten Horror heals for 10% of its maximum health every second while Old Gloomlurker is near. Keep the boss away from it.", 1, 16, 1289927, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Gharalis the Abyssal"] = {
    overview = "Gharalis hits the whole raid with " .. LK.SCREAM .. ", spits acid with " .. LK.SPIT .. " and spreads " .. LK.MIASMA .. ". The spirit of Kathris stuns everyone with " .. LK.PWAIL .. ". Later, " .. LK.POSSESSION .. " makes Gharalis deal 5% more damage and take 20% more.",
    roles = {
        tank = { LK.BITE .. " hits hard and leaves a heavy bleed for 20 seconds.", "Swap tanks after every Vicious Bite and keep Gharalis near the water." },
        healer = { LK.SCREAM .. " is the largest source of damage. Prepare for the 8-second stun from " .. LK.PWAIL .. "." },
        dps = { "Stay out of the boiling water. " .. LK.BOILING .. " deals damage every half second.", "When Kathris appears, bring her down to 40% health within 30 seconds to end the fight." },
    },
    overviewTree = {
        { 1, "Gharalis the Abyssal", "Gharalis the Abyssal is a monstrous beast risen from the depths and possessed by the spirit of Kathris.", 0, 0, nil, nil, 138177 },
        { 0, "Stage One: The Abyssal Beast", "Gharalis fights until he reaches about 1% health.", 1, 0, nil, nil, nil },
        { 2, "Boiling Scream", "Damages all players within 60 yards and deals more damage every 2 seconds for 30 seconds. It cannot be dispelled.", 2, 4, 1263086, nil, nil },
        { 2, "Vicious Bite", "Heavy Physical damage to the current target, which bleeds every second for 20 seconds. Cast about every 20 seconds; swap tanks after each one.", 2, 1, 1263129, nil, nil },
        { 2, "Rotting Spit", "Spits three slow globs of acid at players. They deal Shadow damage where they land and leave pools of acid that deal Nature damage every second.", 2, 0, 1263726, nil, nil },
        { 2, "Reeking Miasma", "Afflicts 3 players for 5 to 8 seconds, slowing them by 30% and damaging them and nearby players every 2 seconds. Step into the water around the arena to remove it, unless the water is boiling.", 2, 0, 1298627, nil, nil },
        { 2, "Boiling Water", "The water boils, dealing heavy damage every 0.5 seconds to anyone inside it.", 2, 16, 1328846, nil, nil },
        { 0, "Stage Two: The Banshee", "At about 1% health Gharalis becomes untargetable and the banshee Kathris comes out of him for 30 seconds. Bring her down to 40% health to end the fight.", 1, 0, nil, nil, nil },
        { 1, "Kathris", "The spirit of the banshee Kathris, who stuns the raid with Piercing Wail.", 2, 0, nil, nil, nil },
        { 2, "Piercing Wail", "Stuns all players for 8 seconds.", 3, 4, 1287735, nil, nil },
        { 0, "Stage Three: Unstable Possession", "If Kathris is still above 40% health after 30 seconds, she returns to Gharalis, who revives at full health with Unstable Possession.", 1, 0, nil, nil, nil },
        { 2, "Unstable Possession", "If Kathris is not brought down to 40% health in time, she re-enters Gharalis and revives him at full health. He deals 5% more damage and takes 20% more.", 2, 2, 1287664, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Kathris the Haunted"] = {
    overview = "Kathris blasts the tank with " .. LK.BOLT .. ", which makes each following " .. LK.BOLT .. " hit harder, tethers players with " .. LK.TETHER .. " and assaults their minds with " .. LK.TORTURED .. ". Each fragmented soul grants Kathris " .. LK.VIGOR .. ", increasing her Shadow damage.",
    roles = {
        tank = { "Each " .. LK.BOLT .. " doubles the damage of the next one. Swap tanks as the stacks build.", "Swap tanks after every Shrouding Bolt. Don't stand on Kathris when Soul Tether begins; it fears nearby players." },
        healer = { LK.SHRIEK .. " interrupts spellcasting for 6 seconds, so avoid being mid-cast when it goes off.", "Remove Tortured Mind before it ends, or the player is mind controlled." },
        dps = { "Stay out of " .. LK.VENT .. ".", "Interrupt Shriek. Players with Soul Rip run far from Kathris and stand together so the souls can be killed with area attacks." },
    },
    overviewTree = {
        { 1, "Kathris the Haunted", "Kathris the Haunted is a tormented banshee bound to the summit, tearing at the souls and minds of the living.", 0, 0, nil, nil, 136184 },
        { 0, "Stage One: The Haunting", "Kathris starts the fight at about 40% health and fights the raid until she reaches about 30%.", 1, 0, nil, nil, nil },
        { 2, "Shrouding Bolt", "Heavy Shadow damage that increases the damage taken from Shrouding Bolt by 100% per stack for 15 seconds.", 2, 1, 1269404, nil, nil },
        { 2, "Tortured Mind", "Curses 5 players. If the curse is not removed within 12 seconds, they are mind controlled.", 2, 0, 1289435, nil, nil },
        { 2, "Haunt", "After a short cast, Kathris channels Shadow damage on the raid. Heal through it.", 2, 0, 1269872, nil, nil },
        { 2, "Shadow Vent", "Shadow damage to players standing in it.", 2, 0, 1289433, nil, nil },
        { 2, "Shriek", "A 2-second cast that deals Shadow damage to all players and silences them for 6 seconds. Interrupt it.", 2, 4, 1269546, nil, nil },
        { 2, "Soul Vigor", "Each Fragmented Soul that spawns increases Kathris' Shadow damage by 2% for the rest of the fight.", 2, 2, 1270187, nil, nil },
        { 0, "Soul Tether: 30%, 20% and 10%", "At about 30%, 20% and 10% health Kathris channels Soul Tether. Kill the Fragmented Souls before they cast Malady.", 1, 0, nil, nil, nil },
        { 2, "Soul Tether", "At about 30%, 20% and 10% health Kathris channels Soul Tether for 30 seconds, placing Soul Rip on 5, then 8, then 10 players.", 2, 0, 1270498, nil, nil },
        { 2, "Soul Rip", "Soul Rip lasts 5 seconds and damages the player and those near them. When it ends, it leaves a shadowy pool and a Fragmented Soul that moves toward Kathris. Spawn the souls far from her and close together.", 2, 0, 1269555, nil, nil },
        { 2, "Malady", "Fragmented Souls that reach Kathris cast Malady, stacking Shadow damage on the whole raid. They can be stunned but not slowed, so stun and kill them quickly.", 2, 4, 1270427, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Anara Chillwind"] = {
    overview = "Anara marks players with " .. LK.LMARK .. " and " .. LK.UMARK .. ". When a mark is removed it leaves a collapsing star or a black hole behind. " .. LK.SING .. " pulls the raid toward Anara for 15 seconds and kills anyone who falls into it. She also calls down " .. LK.STARFALL .. " and knocks the raid back with " .. LK.CASCADE .. ".",
    roles = {
        tank = { "Move Anara away from the collapsing stars and black holes left by her marks.", "Swap tanks for Lunar Fire and Umbral Fire, then have the marked tank dispelled on the far side of the ring." },
        healer = { LK.LFIRE .. " and " .. LK.UFIRE .. " burn their target, then explode on everyone within 20 yards." },
        dps = { "Run away from " .. LK.SING .. " as soon as it begins. It is the top cause of death in the fight.", "Take a few steps as a group after each Starfall cast." },
    },
    overviewTree = {
        { 1, "Anara Chillwind", "Anara Chillwind, the Priestess of the Eclipse, wields both the light and the shadow of Elune.", 0, 0, nil, nil, 136065 },
        { 2, "Astral Bulwark", "Absorbs damage, draining mana instead.", 1, 2, 1271632, nil, nil },
        { 0, "Stage One: Arcane", "Anara uses Arcane magic until about 50% health.", 1, 0, nil, nil, nil },
        { 2, "Lunar Mark", "Marks 3 players about every 15 to 20 seconds with a Magic effect that deals Arcane damage every second until dispelled. When dispelled, it leaves a collapsing star that damages and slows players inside it, so move away from the raid first.", 2, 0, 1271351, nil, nil },
        { 2, "Starfall", "A couple of seconds after the cast ends, stars strike where players were standing, dealing heavy Arcane damage within 3 yards. Take a few steps after the cast. The damage can be resisted.", 2, 0, 1286114, nil, nil },
        { 2, "Lunar Fire", "A Magic effect on the tank that deals Arcane damage every 4 seconds. When it is dispelled or expires, it damages everyone within 20 yards, so swap tanks and get dispelled away from the raid.", 2, 4, 1270650, nil, nil },
        { 0, "Stage Two: Shadow", "After Lunar Cascade, Anara uses Shadow magic for the rest of the fight.", 1, 0, nil, nil, nil },
        { 2, "Lunar Cascade", "At about 50% health Anara moves to the center and sends out three waves of Arcane damage that knock players back. Standing under the bridge blocks it.", 2, 4, 1288388, nil, nil },
        { 2, "Umbral Mark", "Marks players about every 15 to 20 seconds with a Magic effect that deals Shadow damage until dispelled. When dispelled, it forms a black hole that pulls in nearby players and swallows nearby collapsing stars.", 2, 0, 1271352, nil, nil },
        { 2, "Umbral Fire", "A Magic effect on the tank that deals Shadow damage every 4 seconds. When it is dispelled or expires, it damages everyone within 20 yards, so swap tanks and get dispelled away from the raid.", 2, 4, 1270651, nil, nil },
        { 2, "Singularity", "About 2 minutes 30 seconds into the fight, Anara creates a singularity that deals Shadow damage and pulls players in for 15 seconds. Anyone who falls into it is killed instantly. Its damage can be resisted.", 2, 16, 1293989, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Elder Minderel"] = {
    overview = "Elder Minderel fights with Huntresses Sylandris and Aelandra and waves of Blackthorne defenders empowered by " .. LK.STRENGTH .. ". Minderel throws " .. LK.CYCLONE .. " and " .. LK.MOONFIRE .. ", and " .. LK.CRYSTALLIZE .. " can lock him in ice, leaving him weak to Fire.",
    roles = {
        tank = { "The huntresses' " .. LK.LRAGE .. " burns everyone within 12 yards. Keep them away from the raid.", "Keep the two Huntresses apart, and swap tanks on Elder Minderel after each Faerie Fire." },
        healer = { LK.CYCLONE .. " stuns players and reduces their healing received by 75%.", "In the first stage, heal Ala'ro to full health while keeping the tanks alive." },
        dps = { "Use Fire damage while Elder Minderel is frozen by " .. LK.CRYSTALLIZE .. ".", "Kill adds in this order: Druid of the Claw (slow and stun it, as it kills whoever it reaches), Druid of the Talon, then Blackthorne Sentinel." },
    },
    overviewTree = {
        { 0, "Stage One: The Restoration of Ala'ro", "Healing Ala'ro starts the encounter. Heal Ala'ro to full health while fighting the two Huntresses and waves of Blackthorne druids. When Ala'ro is freed, he shatters Elder Minderel's shield.", 0, 0, nil, nil, nil },
        { 1, "Huntress Sylandris", "Throws glaives and burns players with Lucent Beam.", 1, 0, nil, nil, nil },
        { 2, "Lunar Rage", "At 50% health a Huntress deals heavy Arcane damage to everyone within 12 yards, then more every second for 15 seconds. Move away from her.", 2, 1, 1306794, nil, nil },
        { 2, "Glaive", "A glaive that bounces to 2 nearby players.", 2, 0, 1288471, nil, nil },
        { 2, "Lucent Beam", "Places beams that deal Arcane damage to anyone standing in them.", 2, 0, 1300821, nil, nil },
        { 2, "Strength of the Moon", "When the two Huntresses are near each other, their Physical and Arcane damage is increased by 15%. Keep them apart.", 2, 2, 1307848, nil, nil },
        { 1, "Huntress Aelandra", "Throws glaives and burns players with Lucent Beam.", 1, 0, nil, nil, nil },
        { 0, "Stage Two: Elder Minderel", "Once Ala'ro is freed, Elder Minderel joins the fight while the waves of adds continue.", 0, 0, nil, nil, nil },
        { 1, "Elder Minderel", "Elder Minderel defends the Restoration of Ala'ro alongside the Blackthorne druids and huntresses.", 1, 0, nil, nil, 138023 },
        { 2, "Prismatic Affliction", "About every 65 seconds Elder Minderel afflicts players with Bloom (Poison), Wither (Disease), Enfeeble (Curse) and Moonfire at the same time. Everyone who can should help remove them.", 2, 0, 1286043, nil, nil },
        { 2, "Moonfire", "Hits 7 players with Arcane damage, followed by more every 3 seconds for 12 seconds. It cannot be dispelled.", 2, 0, 1331079, nil, nil },
        { 2, "Cyclone", "A 4-second cast. A cyclone travels outward and returns to Elder Minderel, stunning players it hits for 6 seconds and reducing their healing received by 75%.", 2, 4, 1289916, nil, nil },
        { 2, "Faerie Fire", "Reduces the tank's armor and resistances for 25 seconds. It cannot be dispelled, so swap tanks.", 2, 1, 1288561, nil, nil },
        { 2, "Crystallize", "Ala'ro freezes Elder Minderel and his adds in a block of ice for 10 seconds, increasing the Fire damage they take by 25%.", 2, 2, 1293889, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Tracker Stillwind"] = {
    overview = "Tracker Stillwind imbues his weapons with " .. LK.FROST .. " or " .. LK.FIRE .. ", fires " .. LK.FARROW .. " traps that freeze players, and sweeps the raid with " .. LK.MULTI .. ". " .. LK.BARB .. " leaves a heavy bleed.",
    roles = {
        tank = { LK.PARMOR .. " reduces your armor by 75%. Swap tanks when it lands.", "The off-tank triggers a Freezing Arrow trap just before Howling Wind so the raid can stand in its ice." },
        healer = { LK.BARB .. " bleeds 5 players at once for 15 seconds.", "Serrated Barb hits 5 players at once. Players who are bleeding must stay out of Multi-Shot." },
        dps = { "Move away from " .. LK.FARROW .. " traps before they arm after 3 seconds, and out of " .. LK.MULTI .. ".", "Don't stand in front of Tracker Stillwind while Fiery Armaments is active." },
    },
    overviewTree = {
        { 1, "Tracker Stillwind", "Tracker Stillwind hunts the frozen southern peaks of Hyjal with trap and bow.", 0, 0, nil, nil, 136167 },
        { 2, "Pierce Armor", "Physical damage that reduces the target's armor by 75% for 15 seconds. It can be dodged, parried or blocked.", 1, 1, 1288908, nil, nil },
        { 2, "Enrage", "Tracker Stillwind becomes enraged.", 1, 1, 1288972, nil, nil },
        { 0, "Stage One: Fiery Armaments", "The fight starts with Fire. Every 45 seconds Tracker Stillwind switches between Fire and Frost.", 1, 0, nil, nil, nil },
        { 2, "Fiery Armaments", "Imbues his weapon with Fire for 45 seconds. His attacks deal heavy Fire damage to the tank and to anyone standing in front of him.", 2, 1, 1294270, nil, nil },
        { 2, "Multi-Shot", "About every 10 seconds he turns toward a random player and fires a cone of bolts that hits everyone in it every second for 4 seconds. Move out of the cone.", 2, 0, 1288961, nil, nil },
        { 2, "Serrated Barb", "Hits 5 players about every 45 seconds with Physical damage and a bleed every 3 seconds for 15 seconds. The Luffa trinket removes it.", 2, 4, 1287976, nil, nil },
        { 0, "Stage Two: Frosted Armaments", "After 45 seconds he switches to Frost, then back to Fire every 45 seconds until he is defeated.", 1, 0, nil, nil, nil },
        { 2, "Frosted Armaments", "Imbues his weapon with Frost for 45 seconds. His attacks deal Frost damage to the tank and slow them.", 2, 1, 1294274, nil, nil },
        { 2, "Freezing Arrow", "Places traps under 2 random players that arm after 3 seconds. A triggered trap leaves a patch of ice that slows players in it, and standing in the ice stops Howling Wind from pushing you.", 2, 16, 1288850, nil, nil },
        { 2, "Howling Wind", "Shortly after Freezing Arrow, winds push all players in one direction, slowly for 5 seconds and then hard for 2 seconds, and can blow them off the mountain. Stand in a Freezing Arrow ice patch to stay in place.", 2, 0, 1285990, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Council of Thorns"] = {
    overview = "The four druids fight together. Lady Starsong casts " .. LK.STARSURGE .. " and " .. LK.SWARM .. ", Elder Sendariel calls down " .. LK.HURRICANE .. " and Treants with " .. LK.FONC .. ", Baelin Ashleaf shifts between cat and bear forms, and Mave Whisperwind heals the council with " .. LK.REJUV .. " and " .. LK.TRANQ .. ".",
    roles = {
        tank = { "Baelin's " .. LK.MAUL .. " and " .. LK.RIP .. " hit hard, and " .. LK.ROAR .. " increases the council's damage by 5%.", "Use four tanks, one for each druid. Keep Baelin out of sight of the others so Empowering Roar doesn't reach them." },
        healer = { LK.SWARM .. " lowers chance to hit and deals heavy Nature damage over 21 seconds.", "Dispel Moonfire from Lady Starsong's tank and Mass Insect Swarm from the raid quickly." },
        dps = { "Interrupt Mave Whisperwind's " .. LK.TRANQ .. " if you can, and move out of " .. LK.HURRICANE .. ".", "The four druids share a health pool, so switch targets while Barkskin is active." },
    },
    overviewTree = {
        { 1, "Lady Starsong", "A balance druid. Her aura, Astral Weakness, lowers the Arcane resistance of players within 20 yards and increases the Arcane and Nature damage they take by 25%.", 0, 0, nil, nil, 136169 },
        { 2, "Starsurge", "A 3-second cast that deals heavy Arcane damage to the current target, about every 22 seconds.", 1, 0, 1280472, nil, nil },
        { 2, "Mass Insect Swarm", "Poisons up to 5 players about every 45 seconds, reducing their chance to hit by 25% and dealing Nature damage every 3 seconds for 21 seconds. Dispel it quickly.", 1, 4, 1289133, nil, nil },
        { 2, "Moonfire", "A Magic effect on the tank that deals Arcane damage over time, about every 16 seconds. When it is dispelled it leaves a pool of Arcane Weakness, so move out of it.", 1, 0, 1280468, nil, nil },
        { 2, "Arcane Weakness", "Increases Arcane damage taken.", 1, 0, 1335345, nil, nil },
        { 1, "Elder Sendariel", "Calls down Hurricane and summons Treants. His aura, Emerald Influence, reduces the healing received by players within 20 yards by 15%.", 0, 0, nil, nil, 136168 },
        { 2, "Hurricane", "About every 45 seconds, calls down a hurricane that deals Nature damage every 3 seconds for 30 seconds to everyone inside and slows them by 25%.", 1, 16, 1289129, nil, nil },
        { 2, "Force of Nature", "About 15 seconds into the fight and every 40 to 45 seconds after, places a seed that blooms after 5 seconds, creating Treants.", 1, 2, 1281765, nil, nil },
        { 2, "Barkskin", "Reduces damage taken by 75% for 30 seconds. It can be cast on any ally, including Treants, so switch targets while it lasts.", 1, 2, 1289128, nil, nil },
        { 1, "Baelin Ashleaf", "A feral druid who shifts between cat and bear forms. His aura, Savage Guidance, reduces the damage the council takes by 5%.", 0, 0, nil, nil, 136171 },
        { 2, "Dire Cat Form", "Baelin shifts into cat form.", 1, 0, 1289136, nil, nil },
        { 2, "Dire Bear Form", "Baelin shifts into bear form.", 1, 0, 1289137, nil, nil },
        { 2, "Maul", "Greatly increases the damage of the next attack, about every 6 seconds in bear form.", 1, 1, 1289144, nil, nil },
        { 2, "Rip", "Physical damage every 3 seconds and reduced movement speed.", 1, 1, 1289141, nil, nil },
        { 2, "Tiger's Fury", "In cat form Baelin increases his Physical damage by 30% for 30 seconds. A Hunter's Tranquilizing Shot removes it.", 1, 1, 1289238, nil, nil },
        { 2, "Empowering Roar", "Increases nearby allies' damage by 5%.", 1, 2, 1289145, nil, nil },
        { 1, "Mave Whisperwind", "Heals the council. Her aura, Lunar Guidance, increases the damage of the other council members by 15%.", 0, 0, nil, nil, 136170 },
        { 2, "Rejuvenation", "Heals an ally every 3 seconds for 15 seconds.", 1, 2, 1280564, nil, nil },
        { 2, "Tranquility", "A 1.5-second cast about every 20 seconds that heals all nearby council members every 2 seconds for 10 seconds. Interrupt every cast.", 1, 2, 1280634, nil, nil },
        { 2, "Sunfire", "Fire damage to the target.", 1, 0, 1280669, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["Nythus the Dreambound"] = {
    overview = "Nythus deals constant raid damage with " .. LK.NAGONY .. " and " .. LK.ELIGHT .. ", and " .. LK.DECAY .. " increases Nature damage taken by 60%. " .. LK.UDREAM .. " stops his mana regeneration, and when " .. LK.WAKING .. " takes hold he is stunned and takes 100% more damage.",
    roles = {
        tank = { "Use defensive cooldowns for " .. LK.DECAY .. ", which also increases Nature damage taken by 60%.", "Face Nythus away from the raid and swap tanks every 1 or 2 stacks of Breath of Decay." },
        healer = { LK.NAGONY .. " damages the whole raid every 2 seconds." },
        dps = { "Use all your cooldowns during " .. LK.WAKING .. ", when Nythus takes 100% more damage.", "Free players from Crushing Brambles right away. The fight ends when Nythus reaches 10% health." },
    },
    overviewTree = {
        { 1, "Nythus the Dreambound", "Nythus the Dreambound is a druid lost between the Emerald Dream and the waking world.", 0, 0, nil, nil, 137726 },
        { 0, "Stage One: The Waking Dream", "Nythus draws on the Emerald Dream, damaging the raid constantly while Unstable Dream stops his mana regeneration.", 1, 0, nil, nil, nil },
        { 2, "Rootbound Agony", "Nature damage to all players every 2 seconds.", 2, 4, 1270257, nil, nil },
        { 2, "Emerald Lightning", "Strikes the player farthest from Nythus with lightning that arcs to players within 12 yards, up to 20 targets. Keep a couple of ranged players in the middle to take it.", 2, 0, 1270262, nil, nil },
        { 2, "Breath of Decay", "Nature damage to all players within 40 yards in front of Nythus, increasing Nature damage taken by 60%. Stacks; cast about every 18 to 20 seconds.", 2, 16, 1315237, nil, nil },
        { 2, "Crushing Brambles", "Vines root 5 players and deal Nature damage every 1.5 seconds. Anyone still rooted when the cast ends dies, so break them free quickly.", 2, 0, 1271000, nil, nil },
        { 2, "Unstable Dream", "When Nythus reaches full mana, the Emerald Dream seeps out of him for 30 seconds, stopping his mana regeneration and increasing the raid's mana regeneration by 1000% and haste by 15%.", 2, 0, 1270643, nil, nil },
        { 0, "Stage Two: Dreamless Waking", "When Unstable Dream ends, Nythus is stunned for 10 seconds and takes 100% more damage. Crushing Brambles is cast just before, so free those players or keep them alive.", 1, 0, nil, nil, nil },
        { 2, "Dreamless Waking", "Nythus is stunned for 10 seconds and takes 100% more damage.", 2, 2, 1270648, nil, nil },
    },
}
J.HyjalSummit = J.HyjalSummit or {}
J.HyjalSummit["The Wild King"] = {
    overview = "Valdrus fights in two phases. In the first he shifts every 30 seconds between " .. LK.SPIDER .. ", " .. LK.LIZARD .. " and " .. LK.RAVEN .. ", never taking the same form twice in a row, and casts " .. LK.COSMIC .. " on his tank in human form between them. At 85% health " .. LK.DREAMFALL .. " starts damaging the raid every 2 seconds, and at 65% " .. LK.CONVOKE .. " summons a Wild Spirit every 8 seconds for the rest of the fight. At 45% he casts " .. LK.WILD .. ", combining the abilities of all three forms, and pools of " .. LK.WKASSIM .. " heal him from anyone who stands in them.",
    roles = {
        tank = { "Pull Valdrus to the middle of the room and keep him there. Taunt swap after each " .. LK.LACERATION .. ".", "In " .. LK.LIZARD .. " and " .. LK.WILD .. ", stand at maximum melee range in front of the boss so " .. LK.CHAINW .. " does not jump to the raid. Reposition after " .. LK.SLAM .. ", and in the second phase move in to taunt only when no Chain Lightning is being cast." },
        healer = { LK.DREAMFALL .. " damages the raid every 2 seconds from 85% health until the end of the fight.", "Dispel " .. LK.WKMALIG .. ", a poison on 5 players, and " .. LK.WKSCREECH .. ", a Magic fear on 5 players, as quickly as possible. A Shaman's Tremor Totem also helps against the fear.", "Stay well away from the tank in " .. LK.LIZARD .. " and in the second phase, so " .. LK.CHAINW .. " cannot reach you." },
        dps = { "Once " .. LK.CONVOKE .. " begins, ranged kill the Wild Spirits first. Lead the spirit fixated on you through the boss so melee can cleave it.", "Break players out of " .. LK.WKTOMB .. ", and move away from Valdrus after the charge of " .. LK.SLAM .. ".", "In the second phase, stay out of " .. LK.WKASSIM .. " pools; they damage you and heal the boss." },
    },
    overviewTree = {
        { 1, "The Wild King", "Valdrus Blackthorne, the Wild King, has seized the powers of Hyjal's Wild Gods and leads the Blackthorne from the summit.", 0, 0, nil, nil, 136172 },
        { 0, "Stage One: Shapeshifting", "Every 30 seconds Valdrus takes one of three animal forms, never the same one twice in a row, and returns briefly to human form between them.", 1, 0, nil, nil, nil },
        { 2, "Cosmic Wrath", "A 2-second cast that cannot be interrupted, dealing heavy Nature damage to the tank. Valdrus casts it only in human form, between his animal forms.", 2, 1, 1270178, nil, nil },
        { 2, "Thunder Lizard Form", "Valdrus takes the form of a thunder lizard for 30 seconds, gaining Chain Lightning and Savage Slam.", 2, 0, 1268826, nil, nil },
        { 2, "Chain Lightning", "Cast on the tank and jumps to up to 15 nearby players, dealing Nature damage. Keep the tank at maximum melee range, melee behind the boss and everyone else far away.", 3, 4, 1269904, nil, nil },
        { 2, "Savage Slam", "Valdrus charges a player and, after a 2.7-second cast, stuns everyone near him for 4 seconds. Move away from him after the charge.", 3, 0, 1269868, nil, nil },
        { 2, "Dread Raven Form", "Valdrus becomes a Dread Raven for 30 seconds, gaining Dire Laceration and Dreadful Screech.", 2, 0, 1268774, nil, nil },
        { 2, "Dire Laceration", "Tears into the tank, causing a Physical bleed every 2 seconds and reducing healing received by 50%. Taunt swap after each one.", 3, 1, 1269603, nil, nil },
        { 2, "Dreadful Screech", "Fears 5 random players for 10 seconds. This is a Magic effect that can be dispelled.", 3, 4, 1269585, nil, nil },
        { 2, "Spider Form", "Valdrus takes the form of a spider for 30 seconds, gaining Malignancy and Silken Tomb.", 2, 0, 1268815, nil, nil },
        { 2, "Malignancy", "A poison on 5 players that deals Nature damage every 3 seconds for 30 seconds. Paladins, Druids and Shamans should remove it.", 3, 4, 1269624, nil, nil },
        { 2, "Silken Tomb", "Five players are wrapped in webbed cocoons that the raid must destroy to free them.", 3, 2, 1269767, nil, nil },
        { 2, "Dreamfall", "At 85% health Valdrus throws the Emerald Dream into turmoil, dealing Nature damage to all players every 2 seconds for the rest of the fight.", 2, 4, 1269045, nil, nil },
        { 2, "Convoke the Spirits", "At 65% health Valdrus starts summoning a Wild Spirit from the runes around the room every 8 seconds for the rest of the fight.", 2, 16, 1269047, nil, nil },
        { 1, "Wild Spirit", "Fixates on a random player and detonates if it reaches them, dealing massive damage to them and nearby players.", 2, 0, nil, nil, nil },
        { 2, "Fixate", "The Wild Spirit fixates on a player.", 3, 2, 1327369, nil, nil },
        { 2, "Detonate", "The spirit detonates, dealing heavy Nature damage to nearby players.", 3, 16, 1269508, nil, nil },
        { 0, "Stage Two: Wild Form", "At 45% health Valdrus casts Wild Form. He keeps Dire Laceration, Chain Lightning, Malignancy, Dreamfall and the Wild Spirits, no longer casts Silken Tomb or Savage Slam, and casts Dreadful Screech only once, at the start of the phase.", 1, 0, nil, nil, nil },
        { 2, "Wild Form", "A 15-second cast. Overwhelmed by his own powers, Valdrus becomes a horror with the abilities of several Wild Gods.", 2, 16, 1269150, nil, nil },
        { 2, "Assimilation", "Pools of absorbing magic appear around the room. Players in them take Nature damage every 2 seconds and transfer that much health to the Wild King.", 2, 0, 1269048, nil, nil },
    },
}
