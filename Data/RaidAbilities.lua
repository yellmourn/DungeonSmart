--[[
    DungeonSmart - Data/RaidAbilities.lua
    Boss abilities for the Abilities tab (see DungeonSmart's Data/Abilities.lua).
    Onyxia's spells are from Wowhead's WoW: Forever data. The Barrow Deeps and
    Hyjal Summit abilities come from Warcraft Logs reports of the first kills
    (December 9, 2026), Wowhead tooltips and Deadly Boss Mods.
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
    { 1297589, "Engulfing Flames", nil, "Flames left behind by Deep Breath, burning players who stand in them." },
    { 1297431, "Lava Eruption", "spell_fire_lavaspawn", "In the final stage, lava erupts from the cracks in the lair floor, dealing heavy Fire damage." },
    { 0, "Onyxian Lair Guard", nil, "An elite dragonkin that fights alongside Onyxia. Tank it away from the raid.", 0, 267197 },
    { 1298428, "Blast Nova", nil, "The Lair Guard blasts everyone within 12 yards with Fire.", 1 },
    { 1298438, "Ignite Weapon", nil, "The Lair Guard's melee attacks also burn everyone within 5 yards of its target.", 1 },
}

A.BarrowDeeps = A.BarrowDeeps or {}
A.BarrowDeeps["Chillhowl"] = {
    { 1302882, "Frigid Squall", nil, "Chillhowl channels a freezing gale for 10 seconds, pulling players within about 35 yards toward him. He casts it about every 50 seconds." },
    { 1304936, "Furious Smash", nil, "At the end of Frigid Squall, 11 seconds after the gale begins, Chillhowl smashes everyone within 20 yards for massive damage and leaves a puddle of ice that damages anyone standing in it." },
    { 1302770, "Snowlder Toss", nil, "Chillhowl hurls a giant snowball at a player. It damages and knocks back everyone within 5 yards of where it lands. Move out of the way." },
    { 1302987, "Stalagmite Upheaval", nil, "Two stalagmites travel underground toward random players and erupt, damaging them and everyone within 5 yards. The top cause of death in the fight." },
    { 1305338, "Snowdrift", nil, "Upheaved snow that deals Frost damage every 2 seconds to anyone standing on it." },
    { 1311628, "Blizzard", nil, "A blizzard about 35 yards around Chillhowl that deals Frost damage every 2 seconds for 10 seconds to everyone inside it." },
    { 1302623, "Rime Slam", nil, "Frost damage to the current target. Each hit adds a stack of Bitter Cold, increasing damage taken from Rime Slam by 2% for the rest of the fight." },
}
A.BarrowDeeps["Well of Sorrow"] = {
    { 1311134, "Power Overwhelming", nil, "Three random players gain a stacking effect: their spells cost no mana, rage or energy and they gain 3% haste per stack, but they also pulse growing damage to everyone within 8 yards. Cast about every 30 seconds." },
    { 1293569, "Merciless Flood", nil, "The Well floods the area, dealing heavy Frost damage to the whole raid." },
    { 1293400, "Summon Tears", nil, "Three Corrupted Tears rise from the Well about every 40 seconds. Each leaves a green puddle when it dies; a player with Power Overwhelming who steps in it loses all their stacks." },
    { 1293599, "Hydraulic Press", nil, "An instant, heavy Frost blow against the current tank." },
    { 1293604, "Violent Swell", nil, "If no one is in melee range of the Well, it casts Violent Swell about 4 times a second, dealing heavy damage to all players. Keep someone in melee range at all times." },
}

A.BarrowDeeps["Khalith the Dreadspinner"] = {
    { 0, "Khalith the Dreadspinner", nil, "Fixates on players and chases them.", 0, 259902 },
    { 1308207, "Fixate", nil, "Khalith fixates on a random player for 20 seconds and chases them. If she reaches them, she casts Coiled Gallows. A new target is chosen about 1 second after each Fixate ends.", 1 },
    { 1308194, "Coiled Gallows", nil, "After a 4-second cast, Khalith wraps the player she reaches in a web that incapacitates them. Kill the web to free them.", 1 },
    { 1311115, "Enrage", nil, "If Broodweaver Arrax dies first, Khalith enrages, gaining 500% attack speed.", 1 },
    { 0, "Broodweaver Arrax", nil, "Khalith's broodweaver. It attacks its target and poisons the raid.", 0, 271308 },
    { 1292327, "Dreadful Pierce", nil, "A 2-second cast that deals heavy Physical damage to the tank, about every 13 to 17 seconds.", 1 },
    { 1292328, "Ruinous Blight", nil, "Inflicts Nature damage to all players and leaves a poison that deals Nature damage every 3 seconds. Cast about every 25 seconds. The poison can be dispelled.", 1 },
    { 26662, "Berserk", nil, "If Khalith dies first, Arrax goes berserk, gaining 150% attack speed.", 1 },
}

A.BarrowDeeps["Amethrax"] = {
    { 1304518, "Amethyst Attunement", nil, "Amethrax draws in the small amethyst crystals around the room, forming a large Unstable Amethyst." },
    { 1305127, "Amethyst Expulsion", nil, "Small amethysts burst out of Amethrax and fill the room, forming a large Unstable Amethyst." },
    { 1305867, "Geode Pulse", nil, "Cast twice, about 12 seconds apart. An initial blast of Arcane damage to all players, followed by Arcane damage over 5 seconds." },
    { 1322304, "Crystal Breaker", nil, "A massive crystalline punch that deals heavy Physical damage in a cone, knocks back all targets struck and resets the tank's threat. Each hit adds Jagged Wounds, increasing damage taken from Crystal Breaker by 50% for 15 seconds." },
    { 1306262, "Unstable Amethyst", nil, "Forms about 4 seconds after each Amethyst Attunement and Amethyst Expulsion, dealing heavy Arcane damage every second to nearby players. Move the raid clockwise around the room to stay clear of each new one." },
}

A.BarrowDeeps["Elder Tangleclaw"] = {
    { 1298801, "Summon Totem", nil, "About 14 seconds into the fight and every 43 to 52 seconds after, Elder Tangleclaw summons 2 or 3 totems." },
    { 1302131, "Chain Lightning", nil, "A bolt of lightning that leaps to nearby targets, hitting up to 5 players. Cast about every 12 to 16 seconds." },
    { 1302496, "Totemic Resurgence", nil, "At 30% health, Elder Tangleclaw summons a totem of each missing element and fully heals all active totems." },
    { 0, "Earth Totem", nil, "Summons Earthen Rumblers until it is destroyed.", 0, 267484 },
    { 1299020, "Call of the Earth", nil, "Summons 4 Earthen Rumblers, then another every 5 seconds until the totem is destroyed. The Rumblers die with the totem.", 1 },
    { 0, "Fire Totem", nil, "Bursts into flame, damaging the whole raid.", 0, 267487 },
    { 1298920, "Flame Nova", nil, "Every 3 seconds the totem bursts into flame, damaging all players. Each burst adds a stack of Kindling Flame, increasing the damage of Flame Nova by 20%.", 1 },
    { 0, "Water Totem", nil, "Traps a player in a damaging bubble.", 0, 267488 },
    { 1301177, "Crushing Waters", nil, "Encases a player in a bubble of water that deals Frost damage until it is destroyed. It can outlast the totem.", 1 },
    { 0, "Wind Totem", nil, "Speeds up Elder Tangleclaw's melee attacks.", 0, 267489 },
    { 1298962, "Furious Assault", nil, "Each of Elder Tangleclaw's melee attacks increases his attack speed by 10%. Destroying the totem resets the effect.", 1 },
}

A.HyjalSummit = A.HyjalSummit or {}
A.HyjalSummit["Bandalar"] = {
    { 1250494, "Wild Slash", nil, "Deals heavy Nature damage to all targets in a cone, about every 20 seconds." },
    { 1250387, "Heaven's Wrath", nil, "Primes 3 players for 6 seconds, then explodes on them and everyone within 10 yards." },
    { 1250381, "Entangling Roots", nil, "Roots a player in place for 9 seconds. This Magic effect comes about 3 seconds before Heaven's Wrath, so dispel it quickly." },
    { 1250320, "Force of Nature", nil, "About 20 seconds into the fight and every minute after, Bandalar channels Force of Nature, calling 7 Treants with about 30,000 health. Off-tanks bring them to the boss so they can be killed together." },
    { 1330887, "Thorns Aura", nil, "Magical thorns deal Nature damage to anyone who attacks Bandalar in melee." },
}
A.HyjalSummit["Ancient of Decay"] = {
    { 1258747, "Mycosis", nil, "A Disease placed on 2 players every 10 to 15 seconds that deals Nature damage every second. When it is removed, it leaves a patch of mushrooms that applies Spore-Scarred. The largest source of damage in the fight." },
    { 1258753, "Spore-Scarred", nil, "Each stack increases Nature damage taken by 20%. Stay out of the mushroom patches left behind by Mycosis." },
    { 1258974, "Putrefaction", nil, "An 8-second channel that grows Fungi around the room. Each Fungus casts Spore Explosion 5 seconds later." },
    { 1258277, "Putrid Strike", nil, "A heavy Physical strike against the tank, about every 10 to 15 seconds." },
    { 1258572, "Rotting Breath", nil, "The Ancient breathes rot on players in front of it, reducing healing taken by 25% for 30 seconds. Stacks." },
    { 0, "Fungus", nil, "Bursts with Spore Explosion, damaging nearby players.", 0, 274411 },
    { 1315458, "Spore Explosion", nil, "The Fungus bursts, damaging nearby players.", 1 },
}
A.HyjalSummit["Time-Lost Battalion"] = {
    { 0, "Basaltus", nil, "Throws boulders and shakes the ground.", 0, 250080 },
    { 1291080, "Boulder Toss", nil, "Hurls a boulder in the direction Basaltus faces, dealing massive damage to anyone in its path.", 1 },
    { 1291107, "Avalanche Wave", nil, "Basaltus stomps the ground, damaging all players and launching them into the air.", 1 },
    { 1313152, "Curse of the Mountain", nil, "Roots a player for 10 seconds and inflicts Shadow damage every 2 seconds. It usually comes right before Boulder Toss, so remove the curse quickly.", 1 },
    { 0, "Vaelorian", nil, "Transforms into a demon and brands players with fel fire.", 0, 250081 },
    { 1291019, "Metamorphosis", nil, "Vaelorian becomes a demon for 10 seconds and casts Chaotic Attack at random players. When it ends his threat is wiped, so taunt him back.", 1 },
    { 1290793, "Chaos Brand", nil, "Brands the tank with Fire damage every second for 8 seconds, leaving patches of fel fire wherever they stand. Keep moving while it lasts.", 1 },
    { 1290729, "Fel Kindling", nil, "Engulfs 5 players in flame, damaging them and everyone near them. It is a Magic effect, so dispel it quickly.", 1 },
    { 1294592, "Chaotic Attack", nil, "A barrage of chaotic missiles that hits random players and everyone within 10 yards of them. Stay spread.", 1 },
    { 0, "Astraea", nil, "Shields herself and calls Arcane Blooms.", 0, 261790 },
    { 1291146, "Phasic Rend", nil, "Arcane damage over time on the tank. When it ends, it deals Arcane damage to the whole raid. Stacks.", 1 },
    { 1291148, "Prismatic Aegis", nil, "Astraea shields herself with a large absorb shield that deals Arcane damage to the whole raid every few seconds until it is broken. Avoid the arcane orbs that appear.", 1 },
    { 1313321, "Arcane Bloom", nil, "Deals Arcane damage to a player until it is dispelled or runs out, then explodes, damaging nearby players. Move away from the raid before it is dispelled.", 1 },
}
A.HyjalSummit["Sylvestris Dusksong"] = {
    { 0, "Sylvestris Dusksong", nil, "Fires arrows at the raid from range.", 0, 257638 },
    { 1272771, "Charged Shot", nil, "A 4-second cast that deals heavy Physical damage to the current target, knocks them back and wipes their threat. Cast about every 17 to 22 seconds.", 1 },
    { 1272758, "Ricochet", nil, "An arrow that bounces between nearby players, hitting up to 20 targets. Stay spread.", 1 },
    { 1272606, "Rain of Arrows", nil, "Arrows rain down at a random player's location for 20 seconds, dealing heavy Physical damage every second. Move out of it.", 1 },
    { 1272794, "Elune's Grace", nil, "At 80% health Elune blesses Sylvestris, reducing all damage she takes by 99% until Stormwraith reaches 60% health.", 1 },
    { 0, "Stormwraith", nil, "Sylvestris' hippogryph. It leaps at players and curses them.", 0, 250071 },
    { 1272962, "Storm Leap", nil, "Leaps to a player, dealing Nature damage and slowing everyone within 10 yards by 30%.", 1 },
    { 1272973, "Ruination", nil, "Curses 5 players about every 30 to 35 seconds. After 15 seconds it deals heavy Shadow damage that is usually fatal, so remove the curse right away.", 1 },
    { 1307007, "Lightning Aura", nil, "Lightning crackles around Stormwraith, damaging players within 10 yards several times per second.", 1 },
    { 1272982, "Rupture", nil, "Causes the tank to bleed every second for 10 seconds. Stacks; swap tanks every 2 or 3 stacks.", 1 },
}
A.HyjalSummit["Old Gloomlurker"] = {
    { 1271816, "Unnerving Mist", nil, "Shrouds all players in mist for the whole fight, so they cannot see anything 23 or more yards away. Mark the edges of the room to find the Horrors." },
    { 1271848, "Gruesome Wail", nil, "Inflicts Physical damage to all players within 30 yards, about every 20 seconds. Armor reduces it." },
    { 1306438, "Mournful Blow", nil, "Knocks the target back and reduces its threat to zero." },
    { 1315307, "Beseech the Mists", nil, "About 30 seconds into the fight and every 45 seconds after, summons a Mist-Forgotten Horror somewhere within 50 yards. It pulses Writhing Agony on the raid until it dies. Send a separate group to kill it." },
    { 1289927, "Renewing Fog", nil, "The Mist-Forgotten Horror heals for 10% of its maximum health every second while Old Gloomlurker is near. Keep the boss away from it." },
    { 0, "Mist-Forgotten Horror", nil, "Summoned from the mists. It does not need to be tanked, and it afflicts the raid with Writhing Agony until it is killed.", 0, 257495 },
    { 1271868, "Writhing Agony", nil, "Conjures the power of mist, dealing Nature damage every 3 seconds.", 1 },
}
A.HyjalSummit["Gharalis the Abyssal"] = {
    { 1263086, "Boiling Scream", nil, "Damages all players within 60 yards and deals more damage every 2 seconds for 30 seconds. It cannot be dispelled." },
    { 1263129, "Vicious Bite", nil, "Heavy Physical damage to the current target, which bleeds every second for 20 seconds. Cast about every 20 seconds; swap tanks after each one." },
    { 1263726, "Rotting Spit", nil, "Spits three slow globs of acid at players. They deal Shadow damage where they land and leave pools of acid that deal Nature damage every second." },
    { 1298627, "Reeking Miasma", nil, "Afflicts 3 players for 5 to 8 seconds, slowing them by 30% and damaging them and nearby players every 2 seconds. Step into the water around the arena to remove it, unless the water is boiling." },
    { 1287664, "Unstable Possession", nil, "If Kathris is not brought down to 40% health in time, she re-enters Gharalis and revives him at full health. He deals 5% more damage and takes 20% more." },
    { 1328846, "Boiling Water", nil, "The water boils, dealing heavy damage every 0.5 seconds to anyone inside it." },
    { 0, "Kathris", nil, "The spirit of the banshee Kathris, who stuns the raid with Piercing Wail.", 0, 254472 },
    { 1287735, "Piercing Wail", nil, "Stuns all players for 8 seconds.", 1 },
}
A.HyjalSummit["Kathris the Haunted"] = {
    { 1269404, "Shrouding Bolt", nil, "Heavy Shadow damage that increases the damage taken from Shrouding Bolt by 100% per stack for 15 seconds." },
    { 1270498, "Soul Tether", nil, "At about 30%, 20% and 10% health Kathris channels Soul Tether for 30 seconds, placing Soul Rip on 5, then 8, then 10 players." },
    { 1270427, "Malady", nil, "Fragmented Souls that reach Kathris cast Malady, stacking Shadow damage on the whole raid. They can be stunned but not slowed, so stun and kill them quickly." },
    { 1269555, "Soul Rip", nil, "Soul Rip lasts 5 seconds and damages the player and those near them. When it ends, it leaves a shadowy pool and a Fragmented Soul that moves toward Kathris. Spawn the souls far from her and close together." },
    { 1289435, "Tortured Mind", nil, "Curses 5 players. If the curse is not removed within 12 seconds, they are mind controlled." },
    { 1270187, "Soul Vigor", nil, "Each Fragmented Soul that spawns increases Kathris' Shadow damage by 2% for the rest of the fight." },
    { 1269546, "Shriek", nil, "A 2-second cast that deals Shadow damage to all players and silences them for 6 seconds. Interrupt it." },
    { 1269872, "Haunt", nil, "After a short cast, Kathris channels Shadow damage on the raid. Heal through it." },
    { 1289433, "Shadow Vent", nil, "Shadow damage to players standing in it." },
}
A.HyjalSummit["Anara Chillwind"] = {
    { 1271351, "Lunar Mark", nil, "Marks 3 players about every 15 to 20 seconds with a Magic effect that deals Arcane damage every second until dispelled. When dispelled, it leaves a collapsing star that damages and slows players inside it, so move away from the raid first." },
    { 1271352, "Umbral Mark", nil, "Marks players about every 15 to 20 seconds with a Magic effect that deals Shadow damage until dispelled. When dispelled, it forms a black hole that pulls in nearby players and swallows nearby collapsing stars." },
    { 1293989, "Singularity", nil, "About 2 minutes 30 seconds into the fight, Anara creates a singularity that deals Shadow damage and pulls players in for 15 seconds. Anyone who falls into it is killed instantly. Its damage can be resisted." },
    { 1286114, "Starfall", nil, "A couple of seconds after the cast ends, stars strike where players were standing, dealing heavy Arcane damage within 3 yards. Take a few steps after the cast. The damage can be resisted." },
    { 1288388, "Lunar Cascade", nil, "At about 50% health Anara moves to the center and sends out three waves of Arcane damage that knock players back. Standing under the bridge blocks it." },
    { 1270650, "Lunar Fire", nil, "A Magic effect on the tank that deals Arcane damage every 4 seconds. When it is dispelled or expires, it damages everyone within 20 yards, so swap tanks and get dispelled away from the raid." },
    { 1270651, "Umbral Fire", nil, "A Magic effect on the tank that deals Shadow damage every 4 seconds. When it is dispelled or expires, it damages everyone within 20 yards, so swap tanks and get dispelled away from the raid." },
    { 1271632, "Astral Bulwark", nil, "Absorbs damage, draining mana instead." },
}
A.HyjalSummit["Elder Minderel"] = {
    { 1289916, "Cyclone", nil, "A 4-second cast. A cyclone travels outward and returns to Elder Minderel, stunning players it hits for 6 seconds and reducing their healing received by 75%." },
    { 1331079, "Moonfire", nil, "Hits 7 players with Arcane damage, followed by more every 3 seconds for 12 seconds. It cannot be dispelled." },
    { 1293889, "Crystallize", nil, "Ala'ro freezes Elder Minderel and his adds in a block of ice for 10 seconds, increasing the Fire damage they take by 25%." },
    { 1288561, "Faerie Fire", nil, "Reduces the tank's armor and resistances for 25 seconds. It cannot be dispelled, so swap tanks." },
    { 1286043, "Prismatic Affliction", nil, "About every 65 seconds Elder Minderel afflicts players with Bloom (Poison), Wither (Disease), Enfeeble (Curse) and Moonfire at the same time. Everyone who can should help remove them." },
    { 1307848, "Strength of the Moon", nil, "When the two Huntresses are near each other, their Physical and Arcane damage is increased by 15%. Keep them apart." },
    { 0, "Huntress Sylandris", nil, "Throws glaives and burns players with Lucent Beam.", 0, 254161 },
    { 1306794, "Lunar Rage", nil, "At 50% health a Huntress deals heavy Arcane damage to everyone within 12 yards, then more every second for 15 seconds. Move away from her.", 1 },
    { 1288471, "Glaive", nil, "A glaive that bounces to 2 nearby players.", 1 },
    { 1300821, "Lucent Beam", nil, "Places beams that deal Arcane damage to anyone standing in them.", 1 },
    { 0, "Huntress Aelandra", nil, "Throws glaives and burns players with Lucent Beam.", 0, 254160 },
}
A.HyjalSummit["Tracker Stillwind"] = {
    { 1294274, "Frosted Armaments", nil, "Imbues his weapon with Frost for 45 seconds. His attacks deal Frost damage to the tank and slow them." },
    { 1294270, "Fiery Armaments", nil, "Imbues his weapon with Fire for 45 seconds. His attacks deal heavy Fire damage to the tank and to anyone standing in front of him." },
    { 1288850, "Freezing Arrow", nil, "Places traps under 2 random players that arm after 3 seconds. A triggered trap leaves a patch of ice that slows players in it, and standing in the ice stops Howling Wind from pushing you." },
    { 1288961, "Multi-Shot", nil, "About every 10 seconds he turns toward a random player and fires a cone of bolts that hits everyone in it every second for 4 seconds. Move out of the cone." },
    { 1287976, "Serrated Barb", nil, "Hits 5 players about every 45 seconds with Physical damage and a bleed every 3 seconds for 15 seconds. The Luffa trinket removes it." },
    { 1288908, "Pierce Armor", nil, "Physical damage that reduces the target's armor by 75% for 15 seconds. It can be dodged, parried or blocked." },
    { 1285990, "Howling Wind", nil, "Shortly after Freezing Arrow, winds push all players in one direction, slowly for 5 seconds and then hard for 2 seconds, and can blow them off the mountain. Stand in a Freezing Arrow ice patch to stay in place." },
    { 1288972, "Enrage", nil, "Tracker Stillwind becomes enraged." },
}
A.HyjalSummit["Council of Thorns"] = {
    { 0, "Lady Starsong", nil, "A balance druid. Her aura, Astral Weakness, lowers the Arcane resistance of players within 20 yards and increases the Arcane and Nature damage they take by 25%.", 0, 250083 },
    { 1280472, "Starsurge", nil, "A 3-second cast that deals heavy Arcane damage to the current target, about every 22 seconds.", 1 },
    { 1289133, "Mass Insect Swarm", nil, "Poisons up to 5 players about every 45 seconds, reducing their chance to hit by 25% and dealing Nature damage every 3 seconds for 21 seconds. Dispel it quickly.", 1 },
    { 1280468, "Moonfire", nil, "A Magic effect on the tank that deals Arcane damage over time, about every 16 seconds. When it is dispelled it leaves a pool of Arcane Weakness, so move out of it.", 1 },
    { 1335345, "Arcane Weakness", nil, "Increases Arcane damage taken.", 1 },
    { 0, "Elder Sendariel", nil, "Calls down Hurricane and summons Treants. His aura, Emerald Influence, reduces the healing received by players within 20 yards by 15%.", 0, 250082 },
    { 1289129, "Hurricane", nil, "About every 45 seconds, calls down a hurricane that deals Nature damage every 3 seconds for 30 seconds to everyone inside and slows them by 25%.", 1 },
    { 1281765, "Force of Nature", nil, "About 15 seconds into the fight and every 40 to 45 seconds after, places a seed that blooms after 5 seconds, creating Treants.", 1 },
    { 1289128, "Barkskin", nil, "Reduces damage taken by 75% for 30 seconds. It can be cast on any ally, including Treants, so switch targets while it lasts.", 1 },
    { 0, "Baelin Ashleaf", nil, "A feral druid who shifts between cat and bear forms. His aura, Savage Guidance, reduces the damage the council takes by 5%.", 0, 250084 },
    { 1289136, "Dire Cat Form", nil, "Baelin shifts into cat form.", 1 },
    { 1289137, "Dire Bear Form", nil, "Baelin shifts into bear form.", 1 },
    { 1289144, "Maul", nil, "Greatly increases the damage of the next attack, about every 6 seconds in bear form.", 1 },
    { 1289141, "Rip", nil, "Physical damage every 3 seconds and reduced movement speed.", 1 },
    { 1289145, "Empowering Roar", nil, "Increases nearby allies' damage by 5%.", 1 },
    { 0, "Mave Whisperwind", nil, "Heals the council. Her aura, Lunar Guidance, increases the damage of the other council members by 15%.", 0, 250085 },
    { 1280564, "Rejuvenation", nil, "Heals an ally every 3 seconds for 15 seconds.", 1 },
    { 1280634, "Tranquility", nil, "A 1.5-second cast about every 20 seconds that heals all nearby council members every 2 seconds for 10 seconds. Interrupt every cast.", 1 },
    { 1280669, "Sunfire", nil, "Fire damage to the target.", 1 },
}
A.HyjalSummit["Nythus the Dreambound"] = {
    { 1270257, "Rootbound Agony", nil, "Nature damage to all players every 2 seconds." },
    { 1270262, "Emerald Lightning", nil, "Strikes the player farthest from Nythus with lightning that arcs to players within 12 yards, up to 20 targets. Keep a couple of ranged players in the middle to take it." },
    { 1315237, "Breath of Decay", nil, "Nature damage to all players within 40 yards in front of Nythus, increasing Nature damage taken by 60%. Stacks; cast about every 18 to 20 seconds." },
    { 1270643, "Unstable Dream", nil, "When Nythus reaches full mana, the Emerald Dream seeps out of him for 30 seconds, stopping his mana regeneration and increasing the raid's mana regeneration by 1000% and haste by 15%." },
    { 1270648, "Dreamless Waking", nil, "Nythus is stunned for 10 seconds and takes 100% more damage." },
    { 1271000, "Crushing Brambles", nil, "Vines root 5 players and deal Nature damage every 1.5 seconds. Anyone still rooted when the cast ends dies, so break them free quickly." },
}
A.HyjalSummit["The Wild King"] = {
    { 1270178, "Cosmic Wrath", nil, "A 2-second cast that cannot be interrupted, dealing heavy Nature damage to the tank. Valdrus casts it only in human form, between his animal forms." },
    { 1268826, "Thunder Lizard Form", nil, "Valdrus takes the form of a thunder lizard for 30 seconds, gaining Chain Lightning and Savage Slam." },
    { 1269904, "Chain Lightning", nil, "Cast on the tank and jumps to up to 15 nearby players, dealing Nature damage. Keep the tank at maximum melee range, melee behind the boss and everyone else far away." },
    { 1269868, "Savage Slam", nil, "Valdrus charges a player and, after a 2.7-second cast, stuns everyone near him for 4 seconds. Move away from him after the charge." },
    { 1268774, "Dread Raven Form", nil, "Valdrus becomes a Dread Raven for 30 seconds, gaining Dire Laceration and Dreadful Screech." },
    { 1269603, "Dire Laceration", nil, "Tears into the tank, causing a Physical bleed every 2 seconds and reducing healing received by 50%. Taunt swap after each one." },
    { 1269585, "Dreadful Screech", nil, "Fears 5 random players for 10 seconds. This is a Magic effect that can be dispelled." },
    { 1268815, "Spider Form", nil, "Valdrus takes the form of a spider for 30 seconds, gaining Malignancy and Silken Tomb." },
    { 1269624, "Malignancy", nil, "A poison on 5 players that deals Nature damage every 3 seconds for 30 seconds. Paladins, Druids and Shamans should remove it." },
    { 1269767, "Silken Tomb", nil, "Five players are wrapped in webbed cocoons that the raid must destroy to free them." },
    { 1269045, "Dreamfall", nil, "At 85% health Valdrus throws the Emerald Dream into turmoil, dealing Nature damage to all players every 2 seconds for the rest of the fight." },
    { 1269047, "Convoke the Spirits", nil, "At 65% health Valdrus starts summoning a Wild Spirit from the runes around the room every 8 seconds for the rest of the fight." },
    { 1269150, "Wild Form", nil, "A 15-second cast. Overwhelmed by his own powers, Valdrus becomes a horror with the abilities of several Wild Gods." },
    { 1269048, "Assimilation", nil, "Pools of absorbing magic appear around the room. Players in them take Nature damage every 2 seconds and transfer that much health to the Wild King." },
    { 0, "Wild Spirit", nil, "Fixates on a random player and detonates if it reaches them, dealing massive damage to them and nearby players.", 0, 256654 },
    { 1327369, "Fixate", nil, "The Wild Spirit fixates on a player.", 1 },
    { 1269508, "Detonate", nil, "The spirit detonates, dealing heavy Nature damage to nearby players.", 1 },
}
