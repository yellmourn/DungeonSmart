--[[
    DungeonSmart - Data/Abilities.lua
    Boss abilities for the Abilities tab, from Wowhead's WoW: Forever Dungeon
    Journal (wowhead.com/forever/dungeon-journal) and NPC pages. Descriptions are
    the game's own spell tooltips; when one is missing the journal asks the game
    client for it.

    EJ.bossAbilities[instanceKey]["Boss Name"] = {
        { spellID, "Name", "icon", "Description", depth }, ...
    }
    depth 1 marks an ability that belongs to the one above it (an add's or a
    phase's ability), shown indented.
]]

local EJ = DungeonSmart
if not EJ then return end
EJ.bossAbilities = EJ.bossAbilities or {}
local A = EJ.bossAbilities

A.BlackfathomDeeps = {
    ["Ghamoo-ra"] = {
        { 5568, "Trample", "spell_nature_natureswrath", "Ghamoo-ra inflicts normal damage plus 8 to nearby players." },
    },
    ["Lady Sarevess"] = {
        { 8435, "Forked Lightning", "spell_nature_chainlightning", "Lady Sarevess inflicts 5 Nature damage to players in a cone in front of her." },
        { 865, "Frost Nova", "spell_frost_frostnova", "Lady Sarevess blasts players near herself for 35 to 38 Frost damage and freezes them in place for up to 8 sec. Damage caused may interrupt the effect." },
        { 6660, "Shoot", "ability_marksmanship", "Lady Sarevess shoots at a player, inflicting Physical damage." },
        { 246, "Slow", "spell_nature_slow", "Lady Sarevess slows the player's movement by 150% and their attack speed by 35% for 10 sec." },
    },
    ["Gelihast"] = {
        { 6533, "Net", "ability_ensnare", "Gelihast immobilizes a player for 10 sec." },
    },
    ["Twilight Lord Kelris"] = {
        { 15587, "Mind Blast", "spell_shadow_unholyfrenzy", "Twilight Lord Kelris inflicts Shadow damage to a player, but causes a high amount of threat." },
        { 8399, "Sleep", "spell_nature_sleep", "Twilight Lord Kelris puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them." },
    },
    ["Aku'mai"] = {
        { 3490, "Frenzied Rage", "spell_shadow_unholyfrenzy", "Aku'mai increases his attack speed by 75% for 5 sec., but reduces the Physical damage dealt by 15." },
        { 3815, "Poison Cloud", "spell_nature_regenerate", "Aku'mai inflicts 50 Nature damage to nearby players every 5 sec. for 45 sec." },
    },
}

A.BlackrockDepths = {
    ["High Interrogator Gerstahn"] = {
        { 13704, "Psychic Scream", "spell_shadow_psychicscream", "High Interrogator Gerstahn lets out a psychic scream, causing up to 5 nearby players to flee for 6 sec." },
        { 12040, "Shadow Shield", "spell_shadow_antishadow", "High Interrogator Gerstahn surrounds herself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers." },
        { 14033, "Mana Burn", "spell_shadow_manaburn", "High Interrogator Gerstahn hits a player with an anti-mana bolt. For each point of mana consumed by the bolt, the target takes 0.5 damage." },
        { 14032, "Shadow Word: Pain", "spell_shadow_shadowwordpain", "High Interrogator Gerstahn utters a word of darkness, inflicting Shadow damage to a player every 3 sec. for 18 sec." },
    },
    ["Lord Roccor"] = {
        { 6524, "Ground Tremor", "spell_nature_earthquake", "Lord Roccor stuns nearby players, rendering them unable to move or attack for 2 sec." },
        { 13729, "Flame Shock", "spell_fire_flameshock", "Lord Roccor instantly burns a player, then inflicts additional Fire damage every 3 sec. for 12 sec." },
        { 13728, "Earth Shock", "spell_nature_earthshock", "Lord Roccor shocks a player with concussive force, inflicting Nature damage and interrupting the spell being cast for 2 sec." },
    },
    ["Houndmaster Grebmar"] = {
        { 13730, "Demoralizing Shout", "ability_warrior_warcry", "Houndmaster Grebmar reduces the melee attack power of nearby players by 10 for 30 sec." },
        { 21049, "Bloodlust", "spell_nature_bloodlust", "Houndmaster Grebmar increases an ally's attack speed by 30% for 30 sec." },
        { 15615, "Pummel", "inv_gauntlets_04", "Houndmaster Grebmar pummels a player for 45 damage and interrupts the spell being cast for 5 sec." },
    },
    ["Ring of Law"] = {
        { 0, "Gorosh the Dervish", nil, nil, 0, 9027 },
        { 15589, "Whirlwind", "ability_whirlwind", nil, 1 },
        { 15708, "Mortal Strike", "ability_warrior_savageblow", "Gorosh the Dervish inflicts 300% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec.", 1 },
        { 21049, "Bloodlust", "spell_nature_bloodlust", "Gorosh the Dervish increases an ally's attack speed by 30% for 30 sec.", 1 },
        { 0, "Grizzle", nil, nil, 0, 9028 },
        { 15579, "Cleave", "ability_warrior_cleave", "Grizzle inflicts normal damage plus 40 to a player and their nearest allies, affecting up to 3 targets.", 1 },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Grizzle increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min.", 1 },
        { 6524, "Ground Tremor", "spell_nature_earthquake", "Grizzle stuns nearby players, rendering them unable to move or attack for 2 sec.", 1 },
        { 0, "Eviscerator", nil, nil, 0, 9029 },
        { 7121, "Anti-Magic Shield", "spell_shadow_antimagicshell", "Eviscerator creates an anti-magic shell around himself, giving it magic immunity for 10 sec.", 1 },
        { 28599, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Eviscerator hurls missiles of dark magic, inflicting Shadow damage to nearby players.", 1 },
        { 16095, "Vicious Rend", "ability_gouge", "Eviscerator inflicts Physical damage to a player every 3 sec. for 15 sec.", 1 },
        { 0, "Ok'thor the Breaker", nil, nil, 0, 9030 },
        { 14621, "Polymorph", "spell_nature_polymorph", "Ok'thor the Breaker transforms a player into a sheep, forcing them to wander around for up to 20 sec. While wandering, they cannot attack or cast spells and any damage will transform them back into their normal form.", 1 },
        { 26192, "Arcane Explosion", "spell_nature_wispsplode", "Ok'thor the Breaker sends out a blast wave of magic, inflicting Arcane damage to nearby players.", 1 },
        { 25055, "Arcane Bolt", "spell_arcane_starfire", "Ok'thor the Breaker hurls a magical bolt at a player, inflicting Arcane damage.", 1 },
        { 13747, "Slow", "spell_nature_slow", "Ok'thor the Breaker increases the time between nearby players' attacks by 54% and slows their movement by 60% for 10 sec.", 1 },
        { 0, "Anub'shiah", nil, nil, 0, 9031 },
        { 15472, "Shadow Bolt", "spell_shadow_shadowbolt", "Anub'shiah hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1 },
        { 15470, "Curse of Tongues", "spell_shadow_curseoftounges", "Anub'shiah forces nearby players to speak in Demonic, reducing their casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target.", 1 },
        { 12493, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Anub'shiah reduces the Physical damage dealt by a player by 1 for 2 min. Only one curse per warlock can be active on any one target.", 1 },
        { 13787, "Demon Armor", "spell_shadow_ragingscream", "Anub'shiah protects herself, increasing armor by 210, Shadow resistance by 3, and health regeneration for 30 min.", 1 },
        { 15471, "Enveloping Web", "spell_nature_earthbind", "Anub'shiah immobilizes a player, increases the time between its attacks by 100%, and prevents it from casting spells for 8 sec.", 1 },
        { 0, "Hedrum the Creeper", nil, nil, 0, 9032 },
        { 15475, "Baneful Poison", "spell_nature_corrosivebreath", "Hedrum the Creeper inflicts 600 Nature damage and an additional 2 damage every 5 sec. to nearby players for 2 min.", 1 },
        { 3609, "Paralyzing Poison", "ability_poisonsting", "Hedrum the Creeper stuns a player, rendering it unable to move or attack for 8 sec.", 1 },
        { 15474, "Web Explosion", "ability_ensnare", "Hedrum the Creeper immobilizes nearby players for 10 sec.", 1 },
    },
    ["Pyromancer Loregrain"] = {
        { 15038, "Scorching Totem", "spell_fire_searingtotem", "Pyromancer Loregrain summons a Scorching Totem at his feet. Totem lasts 35 sec. and attacks a nearby player every 2 sec." },
        { 15041, "Fire Ward", "spell_fire_firearmor", "Pyromancer Loregrain surrounds himself with a shield that lasts 1 min. and can absorb a fixed amount of Fire damage." },
        { 15095, "Molten Blast", "spell_fire_fire", "Pyromancer Loregrain burns a player, inflicting Fire damage." },
        { 15616, "Flame Shock", "spell_fire_flameshock", "Pyromancer Loregrain instantly burns a player, then inflicts additional Fire damage every 3 sec. for 12 sec." },
    },
    ["Lord Incendius"] = {
        { 14099, "Mighty Blow", "inv_gauntlets_05", "Lord Incendius inflicts normal damage plus 25 to a player, knocking them back." },
        { 26977, "Curse of the Elemental Lord", "spell_fire_lavaspawn", nil },
        { 13899, "Fire Storm", "spell_fire_selfdestruct", "Lord Incendius calls down a pillar of flame, burning all players in a selected area for 350 Fire damage and an additional 200 damage every 3 sec. for 30 sec." },
        { 13900, "Fiery Burst", "spell_fire_firebolt", "Lord Incendius inflicts Fire damage to all players in a selected area." },
    },
    ["Warder Stilgiss"] = {
        { 0, "Warder Stilgiss", nil, nil, 0, 9041 },
        { 12544, "Frost Armor", "spell_frost_frostarmor02", "Warder Stilgiss encases himself in a layer of frost that lasts 30 min. The thick ice increases armor by 12, slows melee attackers' movement to 25%, and increases the time between their attacks by 30%.", 1 },
        { 12674, "Frost Nova", "spell_frost_frostnova", "Warder Stilgiss inflicts Frost damage to nearby players, immobilizing them for up to 8 sec.", 1 },
        { 15044, "Frost Ward", "spell_frost_frostward", "Warder Stilgiss surrounds himself with a shield that lasts 1 min. and can absorb a fixed amount of Frost damage.", 1 },
        { 12675, "Frostbolt", "spell_frost_frostbolt02", "Warder Stilgiss inflicts Frost damage to a player and reduces its movement speed for 4 sec.", 1 },
        { 0, "Verek", nil, nil, 0, 9042 },
        { 15042, "Curse of Blood", "spell_shadow_ritualofsacrifice", "Verek increases the Physical damage taken by a player by 1 for 10 min.", 1 },
    },
    ["Fineous Darkvire"] = {
        { 11978, "Kick", "ability_kick", "Fineous Darkvire kicks a player for 2 damage, interrupting the spell being cast for 6 sec." },
        { 8258, "Devotion Aura", "spell_holy_devotionaura", "Fineous Darkvire gives 20 additional armor to nearby allies for 4 min. Players may only have one aura on them per paladin at any one time." },
        { 13953, "Holy Strike", "ability_thunderbolt", "Consecrates his weapon, inflicting 1 additional damage on its next attack. All damage inflicted is based on Holy magic." },
        { 15346, "Seal of Reckoning", "spell_holy_sealofwrath", "Fineous Darkvire surrounds an ally with a seal that lasts 30 sec. Every time the sealed character strikes a player, the sealed character gains health." },
        { 15493, "Holy Light", "spell_holy_holybolt", "Fineous Darkvire calls upon Holy magic to heal an ally." },
    },
    ["Bael'Gar"] = {
        { 13895, "Summon Spawn of Bael'Gar", "spell_fire_lavaspawn", "Bael'Gar summons 1 Spawn of Bael'Gar in a selected area to aid him in battle for 3 min. The violent summoning also inflicts 1500 Fire damage to players in the selected area." },
        { 23379, "Magma Splash", "spell_fire_immolation", nil },
    },
    ["General Angerforge"] = {
        { 15572, "Sunder Armor", "ability_warrior_sunder", "General Angerforge hacks at a player's armor, reducing it by 0 per Sunder Armor. Can be applied up to 5 times. Lasts 30 sec." },
    },
    ["Golem Lord Argelmach"] = {
        { 15305, "Chain Lightning", "spell_nature_chainlightning", "Golem Lord Argelmach strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 5 targets, inflicting greater Nature damage to each successive target." },
        { 15507, "Lightning Shield", "spell_nature_lightningshield", "Golem Lord Argelmach surrounds himself with 3 balls of lightning that have 50% chance of striking melee or ranged attackers for 4 damage. Each time the lightning shield strikes, a ball of lightning dissipates. Thus, the shield expires after 10 min. or after it has struck 3 times." },
        { 15605, "Shock", "spell_nature_wispheal", "Golem Lord Argelmach instantly throws a bolt of lightning at a player, inflicting Nature damage." },
    },
    ["Hurley Blackbreath"] = {
        { 14872, "Drunken Rage", "spell_shadow_unholyfrenzy", "Hurley Blackbreath increases his attack speed by 50% and increases the Physical damage it deals by 50 for 15 sec." },
        { 9573, "Flame Breath", "spell_fire_fire", "Hurley Blackbreath inflicts 10 Fire damage to players in a cone in front of him." },
    },
    ["Phalanx"] = {
        { 14099, "Mighty Blow", "inv_gauntlets_05", "Phalanx inflicts normal damage plus 25 to a player, knocking them back." },
        { 15588, "Thunderclap", "spell_nature_thunderclap", "Phalanx inflicts 71 to 79 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec." },
        { 15285, "Fireball Volley", "spell_fire_flamebolt", "Phalanx inflicts Fire damage to nearby players." },
    },
    ["Ambassador Flamelash"] = {
        { 14744, "Burning Spirit", "spell_fire_fire", "Ambassador Flamelash increases the damage he deals by 30 for 3 min." },
    },
    ["The Seven"] = {
        { 0, "Anger'rel", nil, nil, 0, 9035 },
        { 12169, "Shield Block", "ability_defend", "Anger'rel increases his chance to block by 75% for 5 sec., but will only block 1 attack.", 1 },
        { 15062, "Shield Wall", "ability_warrior_shieldwall", "Anger'rel reduces the Physical and magical damage taken by himself by 75% for 10 sec.", 1 },
        { 11971, "Sunder Armor", "ability_warrior_sunder", "Anger'rel hacks at a player's armor, reducing it by 0 per Sunder Armor. Can be applied up to 5 times. Lasts 30 sec.", 1 },
        { 0, "Seeth'rel", nil, nil, 0, 9038 },
        { 15244, "Cone of Cold", "spell_frost_glacier", "Seeth'rel inflicts Frost damage to players in a cone in front of her, reducing their movement speed for 8 sec.", 1 },
        { 12544, "Frost Armor", "spell_frost_frostarmor02", "Seeth'rel encases herself in a layer of frost that lasts 30 min. The thick ice increases armor by 12, slows melee attackers' movement to 25%, and increases the time between their attacks by 30%.", 1 },
        { 12674, "Frost Nova", "spell_frost_frostnova", "Seeth'rel inflicts Frost damage to nearby players, immobilizing them for up to 8 sec.", 1 },
        { 15044, "Frost Ward", "spell_frost_frostward", "Seeth'rel surrounds herself with a shield that lasts 1 min. and can absorb a fixed amount of Frost damage.", 1 },
        { 12675, "Frostbolt", "spell_frost_frostbolt02", "Seeth'rel inflicts Frost damage to a player and reduces its movement speed for 4 sec.", 1 },
        { 0, "Dope'rel", nil, nil, 0, 9040 },
        { 15582, "Backstab", "ability_backstab", "Dope'rel inflicts normal damage plus 30 to a player, but only if attacking from behind.", 1 },
        { 15087, "Evasion", "spell_shadow_shadowward", "Dope'rel increases the rogue's chance to dodge by 50% for 15 sec.", 1 },
        { 12540, "Gouge", "ability_gouge", "Dope'rel inflicts 20 damage to a player and stuns them for up to 4 sec. They will automatically stop attacking. Target must be facing them. Any damage received by the stunned target will revive it.", 1 },
        { 15583, "Rupture", "ability_rogue_rupture", "Dope'rel inflicts Physical damage to a player every 2 sec. for 10 sec.", 1 },
        { 15581, "Sinister Strike", "spell_shadow_ritualofsacrifice", "Dope'rel inflicts normal damage plus 3 to a player.", 1 },
        { 0, "Gloom'rel", nil, nil, 0, 9037 },
        { 15584, "Cleave", "ability_warrior_cleave", "Gloom'rel inflicts normal damage plus 30 to a player and their nearest allies, affecting up to 3 targets.", 1 },
        { 9080, "Hamstring", "ability_shockwave", "Gloom'rel inflicts weapon damage plus 1 to a player, reducing its movement speed by 60% for 10 sec.", 1 },
        { 13737, "Mortal Strike", "ability_warrior_savageblow", "Gloom'rel inflicts 130% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec.", 1 },
        { 13847, "Recklessness", "ability_criticalstrike", nil, 1 },
        { 0, "Vile'rel", nil, nil, 0, 9036 },
        { 15586, "Heal", "spell_holy_heal", "Vile'rel calls upon Holy magic to heal an ally.", 1 },
        { 15587, "Mind Blast", "spell_shadow_unholyfrenzy", "Vile'rel inflicts Shadow damage to a player, but causes a high amount of threat.", 1 },
        { 11974, "Power Word: Shield", "spell_holy_powerwordshield", "Vile'rel wraps an ally in a shield that lasts up to 30 sec., absorbing a maximum of 137 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks.", 1 },
        { 0, "Hate'rel", nil, nil, 0, 9034 },
        { 14033, "Mana Burn", "spell_shadow_manaburn", "Hate'rel hits a player with an anti-mana bolt. For each point of mana consumed by the bolt, the target takes 0.5 damage.", 1 },
        { 15232, "Shadow Bolt", "spell_shadow_shadowbolt", "Hate'rel hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1 },
        { 12040, "Shadow Shield", "spell_shadow_antishadow", "Hate'rel surrounds herself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers.", 1 },
        { 0, "Doom'rel", nil, nil, 0, 9039 },
        { 8994, "Banish", "spell_shadow_cripple", "Doom'rel banishes a player, preventing all action but making them invulnerable for up to 15 sec. Only one target can be banished at a time.", 1 },
        { 12493, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Doom'rel reduces the Physical damage dealt by a player by 1 for 2 min. Only one curse per warlock can be active on any one target.", 1 },
        { 13787, "Demon Armor", "spell_shadow_ragingscream", "Doom'rel protects himself, increasing armor by 210, Shadow resistance by 3, and health regeneration for 30 min.", 1 },
        { 12742, "Immolate", "spell_fire_immolation", "Doom'rel burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec.", 1 },
        { 15245, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Doom'rel hurls missiles of dark magic, inflicting Shadow damage to nearby players.", 1 },
        { 15092, "Summon Voidwalkers", "spell_shadow_summonvoidwalker", nil, 1 },
    },
    ["Magmus"] = {
        { 13900, "Fiery Burst", "spell_fire_firebolt", "Magmus inflicts Fire damage to all players in a selected area." },
        { 24375, "War Stomp", "ability_bullrush", "Magmus inflicts normal damage plus 500 to nearby players, knocking them back and stunning them for 5 sec." },
    },
    ["Emperor Dagran Thaurissan"] = {
        { 0, "Emperor Dagran Thaurissan", nil, nil, 0, 9019 },
        { 17492, "Hand of Thaurissan", "spell_fire_fireball", "Emperor Dagran Thaurissan inflicts Fire damage to a player, stunning them for 5 sec.", 1 },
        { 15636, "Avatar of Flame", "spell_fire_incinerate", "Emperor Dagran Thaurissan surrounds himself in flames for 10 sec., giving himself magic immunity and the ability to inflict 200 Fire damage to a player on attack.", 1 },
        { 15642, "Ironfoe", "spell_holy_auraoflight", nil, 1 },
        { 0, "Princess Moira Bronzebeard", nil, nil, 0, 8929 },
        { 15586, "Heal", "spell_holy_heal", "Princess Moira Bronzebeard calls upon Holy magic to heal an ally.", 1 },
        { 10929, "Renew", "spell_holy_renew", "Princess Moira Bronzebeard heals the target of 670 damage over 15 sec.", 1 },
        { 10901, "Power Word: Shield", "spell_holy_powerwordshield", "Draws on the soul of the party member to shield them, absorbing 950 damage. Lasts 30 sec. While the shield holds, spellcasting will not be interrupted by damage. Once shielded, the target cannot be shielded again for 15 sec.", 1 },
        { 15587, "Mind Blast", "spell_shadow_unholyfrenzy", "Princess Moira Bronzebeard inflicts Shadow damage to a player, but causes a high amount of threat.", 1 },
        { 15654, "Shadow Word: Pain", "spell_shadow_shadowwordpain", "Princess Moira Bronzebeard utters a word of darkness, inflicting Shadow damage to a player every 3 sec. for 18 sec.", 1 },
        { 10934, "Smite", "spell_holy_holysmite", "Smite a player for 167 to 186 Holy damage.", 1 },
        { 15537, "Shadow Bolt", "spell_shadow_shadowbolt", "Princess Moira Bronzebeard hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1 },
    },
}

A.CityofDalaran = {
    ["Atrexis the Grave Knight"] = {
        { 6713, "Disarm", "ability_warrior_disarm", "Atrexis the Grave Knight disarms a player, forcing them to stop wielding its weapon for 6 sec." },
        { 1303266, "Raise Dead", "spell_shadow_raisedead", nil },
        { 1303264, "Unholy Frenzy", "spell_shadow_unholyfrenzy", "Atrexis the Grave Knight increases an ally's attack speed by 75% for 20 sec, but also inflicts 2 Nature damage to that ally every 2 sec." },
        { 3391, "Thrash", "ability_ghoulfrenzy", "Atrexis the Grave Knight gives himself 2 extra attacks." },
        { 12057, "Strike", "ability_rogue_ambush", "Atrexis the Grave Knight strikes at a player, inflicting weapon damage plus 8." },
    },
    ["Arcane Anomaly"] = {
        { 1240682, "Arcane Bolt", "spell_arcane_starfire", "Arcane Anomaly hurls a magical bolt at a player, inflicting Arcane damage." },
        { 1241501, "Focal Blast", "ability_mage_arcanesurge", "Channels energy forward dealing damage to any targets caught within the blast." },
    },
    ["Arcanic Enigma"] = {
        { 1224125, "Silence", "spell_holy_silence", "Arcanic Enigma silences a player, preventing it from casting spells for 10 sec." },
        { 1240869, "Manamorph", "spell_nature_wispsplode", "Arcanic Enigma transforms a player into an animal, forcing them to wander around for up to 8 sec. While wandering, the polymorph cannot attack or cast spells." },
        { 1304455, "Summon Manaling", "spell_holy_mindsooth", nil },
    },
    ["Unstable Sentinel"] = {
        { 1241329, "Malfunction", "spell_arcane_blast", "A malfunction has occurred. Every 2s arcane energy is released dealing damage to players in a nearby area." },
        { 16169, "Arcing Smash", "ability_warrior_cleave", "Unstable Sentinel lashes out in a vicious arc, inflicting normal damage plus 5 to players in a cone in front of him." },
        { 1241325, "Arcane Explosion", "spell_nature_wispsplode", "Unstable Sentinel sends out a blast wave of magic, inflicting 15 Arcane damage to nearby players." },
    },
    ["Mana Devourer"] = {
        { 1240750, "Debilitate", "spell_shadow_chilltouch", "Mana Devourer hits a player with a bolt of draining arcane power that siphons up to 200 mana." },
        { 1240738, "Drain Vitality", "ability_druid_twilightswrath", "Mana Devourer drains the vitality of the target, causing 24 to 26 Arcane damage and an additional 33 to 37 Arcane damage over 10 sec." },
    },
    ["Fel Ancient"] = {
        { 1240692, "Fel Timbers", "ability_smash", "The Fel Ancient sends noxious vines toward a player, inflicting 24 to 26 Nature damage to players within 5 yds and creating poisonous fumes at the location that deal 10 to 11 Nature damage every 1 sec for 10 sec." },
        { 1240688, "Entangle", "spell_nature_stranglevines", "Fel Ancient entangles nearby players in roots, inflicting Nature damage every 3 sec. and immobilizing them for up to 6 sec." },
        { 1240687, "Trample", "spell_nature_natureswrath", "Fel Ancient inflicts normal damage plus 15 to nearby players." },
    },
    ["Lyn the Ignored"] = {
        { 1304473, "Curse of Thorns", "spell_shadow_antishadow", "Lyn the Ignored curses a player for 3 min, giving it 50% chance to take 19 to 41 damage on attack." },
        { 1303266, "Raise Dead", "spell_shadow_raisedead", nil },
    },
    ["Shade of the Archmage"] = {
        { 1241515, "Bounding Mana", "ability_mage_netherwindpresence", "Launches a mana infused orb toward a random player that travels out and returns to its origin. Players hit are inflicted with 285 to 315 Arcane damage." },
        { 1303598, "Mass Polymorph", "spell_nature_doublepolymorph2", "Shade of the Archmage transforms nearby players into an animal, forcing them to wander around for up to 8 sec. While wandering, they cannot attack or cast spells." },
        { 1304398, "Arcane Explosion", "spell_nature_wispsplode", "Shade of the Archmage sends out a blast wave of magic, inflicting 9 to 11 Arcane damage to nearby players." },
        { 1241506, "Arcane Bolt", "spell_nature_starfall", "Shade of the Archmage inflicts 15 to 19 Arcane damage to a player." },
        { 1303350, "Slow", "spell_nature_slow", "Shade of the Archmage increases the time between nearby players' attacks by 30% and slows their movement and casting speed by 70% for 3 sec." },
        { 1303599, "Evocation", "spell_nature_purge", "While channeling this spell, their mana regenerates at an accelerated rate." },
    },
}

A.Deadmines = {
    ["Rhahk'Zor"] = {
        { 6304, "Rhahk'Zor Slam", "inv_gauntlets_05", "Rhahk'Zor inflicts 75 damage to a player, stunning them for 3 sec." },
    },
    ["Miner Johnson (Rare)"] = {
        { 12097, "Pierce Armor", "spell_shadow_vampiricaura", "Miner Johnson reduces a player's armor by 75% for 20 sec." },
    },
    ["Sneed"] = {
        { 0, "Sneed's Shredder", nil, nil, 0, 642 },
        { 7399, "Terrify", "ability_physical_taunt", "Terrifies a player, causing them to flee in fear for 4 sec. Only 1 target can be terrified at a time.", 1 },
        { 3603, "Distracting Pain", "ability_racial_cannibalize", "Sneed's Shredder reduces a player's casting speed by 35% for 15 sec.", 1 },
        { 0, "Sneed", nil, nil, 0, 643 },
        { 6713, "Disarm", "ability_warrior_disarm", "Sneed disarms a player, forcing them to stop wielding its weapon for 6 sec.", 1 },
    },
    ["Gilnid"] = {
        { 5213, "Molten Metal", "spell_fire_fireball", "Gilnid inflicts 30 Fire damage every 3 sec. to a player, increasing the time between its attacks by 54% and its movement by 50% for 15 sec." },
    },
    ["Mr. Smite"] = {
        { 6432, "Smite Stomp", "ability_warstomp", nil },
        { 6435, "Smite Slam", "inv_gauntlets_05", "Mr. Smite inflicts 50 damage to a player, stunning them for 3 sec." },
        { 3391, "Thrash", "ability_ghoulfrenzy", "Mr. Smite gives himself 2 extra attacks." },
        { 6264, "Nimble Reflexes", "ability_meleedamage", "Mr. Smite increases his chance to parry by 75% for 8 sec." },
    },
    ["Captain Greenskin"] = {
        { 5208, "Poisoned Harpoon", "ability_poisons", "Captain Greenskin inflicts normal damage plus 30 to a player, then an additional 45 Nature damage every 10 sec. for 1 min." },
        { 5532, "Cleave", "ability_warrior_cleave", "Captain Greenskin inflicts normal damage plus 10 to a player and their nearest ally." },
    },
    ["Edwin VanCleef"] = {
        { 3391, "Thrash", "ability_ghoulfrenzy", "Edwin VanCleef gives himself 2 extra attacks." },
    },
    ["Cookie"] = {
        { 6306, "Acid Splash", "inv_drink_06", "Cookie inflicts 50 Nature damage to nearby players every 5 sec. for 30 sec." },
        { 5174, "Cookie's Cooking", "spell_holy_heal", "Cookie heals himself for 120." },
    },
}

A.DireMaulEast = {
    ["Pusillin"] = {
        { 22735, "Spirit of Runn Tum", "inv_misc_food_55", nil },
        { 17145, "Blast Wave", "spell_holy_excorcism_02", "Pusillin unleashes a wave of flame, inflicting Fire damage to nearby players and reducing their movement speed for 6 sec." },
        { 14145, "Fire Blast", "spell_fire_fireball", "Pusillin inflicts Fire damage to a player." },
        { 15242, "Fireball", "spell_fire_flamebolt", "Pusillin inflicts Fire damage to a player." },
    },
    ["Zevrim Thornhoof"] = {
        { 22651, "Sacrifice", "spell_shadow_antimagicshell", nil },
        { 22478, "Intense Pain", "spell_shadow_shadowwordpain", "Zevrim Thornhoof inflicts 200 Shadow damage to nearby players every 3 sec. for 15 sec." },
    },
    ["Hydrospawn"] = {
        { 22420, "Submersion", "spell_shadow_demonbreath", "Hydrospawn reduces the Stamina of nearby players by 10 for 1 min." },
        { 22421, "Massive Geyser", "spell_frost_summonwaterelemental", nil },
        { 22419, "Riptide", "ability_warrior_disarm", nil },
        { 22714, "Summon Hydroling", "spell_frost_chillingblast", nil },
        { 22715, "Hydrojet", "spell_frost_chillingblast", "Hydrospawn knocks nearby players back and reduces their movement speed to 38 to 62% of normal for until canceled." },
    },
    ["Lethtendris"] = {
        { 16247, "Curse of Thorns", "spell_shadow_antishadow", "Lethtendris curses a player for 3 min., giving it 50% chance to take 38 to 82 damage on attack." },
        { 13338, "Curse of Tongues", "spell_shadow_curseoftounges", "Lethtendris forces a player to speak in Demonic, reducing its casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target." },
        { 22709, "Void Bolt", "spell_shadow_shadowbolt", "Lethtendris sends a bolt of dark magic at a player, inflicting 1000 Shadow damage." },
        { 14887, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Lethtendris hurls missiles of dark magic, inflicting Shadow damage to nearby players." },
        { 20787, "Immolate", "spell_fire_immolation", "Lethtendris burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec." },
        { 22710, "Enlarge", "spell_nature_strength", nil },
    },
    ["Alzzin the Wildshaper"] = {
        { 22661, "Enervate", "ability_creature_poison_03", nil },
        { 22662, "Wither", "spell_nature_nullifydisease", nil },
        { 22128, "Thorns", "spell_nature_thorns", "Thorns sprout from the friendly target causing 20 Nature damage to attackers when hit. Lasts 10 min." },
        { 22691, "Disarm", "ability_warrior_disarm", "Alzzin the Wildshaper disarms a player, forcing them to stop wielding its weapon for 6 sec." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Alzzin the Wildshaper inflicts normal damage plus 30 to a player and knocks it back." },
        { 7948, "Wild Regeneration", "spell_nature_rejuvenation", "Alzzin the Wildshaper heals himself for 38 to 62 damage every 2 sec. for 20 sec." },
        { 22689, "Mangle", "ability_druid_disembowel", "Alzzin the Wildshaper inflicts 200 damage to a player every 2 sec. and slows its movement by 50% for 20 sec." },
        { 19319, "Vicious Bite", "ability_racial_cannibalize", "Alzzin the Wildshaper bites a player, inflicting Physical damage." },
    },
}

A.DireMaulNorth = {
    ["Guard Mol'dar"] = {
        { 22818, "Mol'dar's Moxie", "spell_nature_massteleport", "Overall Stamina increased by 15%." },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Guard Mol'dar increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 15749, "Shield Charge", "ability_warrior_charge", "Guard Mol'dar charges a player, knocking them back and inflicting normal damage plus 150." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Guard Mol'dar inflicts normal damage plus 30 to a player and knocks it back." },
        { 11972, "Shield Bash", "ability_warrior_shieldbash", "Guard Mol'dar bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec." },
    },
    ["Stomper Kreeg"] = {
        { 22833, "Booze Spit", "inv_drink_05", nil },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Stomper Kreeg increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 16740, "War Stomp", "ability_bullrush", "Stomper Kreeg knocks nearby players back, stunning them for until canceled." },
        { 22835, "Drunken Rage", "spell_shadow_sacrificialshield", nil },
        { 15577, "Whirlwind", "ability_whirlwind", nil },
    },
    ["Guard Fengus"] = {
        { 15749, "Shield Charge", "ability_warrior_charge", "Guard Fengus charges a player, knocking them back and inflicting normal damage plus 150." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Guard Fengus inflicts normal damage plus 30 to a player and knocks it back." },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Guard Fengus increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 11972, "Shield Bash", "ability_warrior_shieldbash", "Guard Fengus bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec." },
    },
    ["Guard Slip'kik"] = {
        { 15749, "Shield Charge", "ability_warrior_charge", "Guard Slip'kik charges a player, knocking them back and inflicting normal damage plus 150." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Guard Slip'kik inflicts normal damage plus 30 to a player and knocks it back." },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Guard Slip'kik increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 11972, "Shield Bash", "ability_warrior_shieldbash", "Guard Slip'kik bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec." },
    },
    ["Captain Kromcrush"] = {
        { 22859, "Mortal Cleave", "ability_warrior_savageblow", "Captain Kromcrush inflicts 150% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec." },
        { 22860, "Call Reavers", "ability_bullrush", nil },
        { 22857, "Retaliation", "ability_warrior_challange", "Captain Kromcrush instantly counterattack any player that strikes them in melee for 15 sec. Melee attacks made from behind cannot be counterattacked." },
        { 19134, "Intimidating Shout", "ability_golemthunderclap", "Captain Kromcrush shouts at a player, paralyzing it with terror for 8 sec. and causing all other nearby players to flee in fear." },
        { 8599, "Enrage", "spell_shadow_unholyfrenzy", nil },
    },
    ["King Gordok"] = {
        { 0, "King Gordok", nil, nil, 0, 11501 },
        { 22886, "Berserker Charge", "ability_warrior_charge", "King Gordok charges at a player, knocking them back and inflicting normal damage plus 300.", 1 },
        { 15708, "Mortal Strike", "ability_warrior_savageblow", "King Gordok inflicts 300% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec.", 1 },
        { 15572, "Sunder Armor", "ability_warrior_sunder", "King Gordok hacks at a player's armor, reducing it by 0 per Sunder Armor. Can be applied up to 5 times. Lasts 30 sec.", 1 },
        { 16727, "War Stomp", "ability_bullrush", "King Gordok inflicts normal damage plus 50 to nearby players, knocking them back and stunning them for 5 sec.", 1 },
        { 0, "Cho'Rush the Observer", nil, nil, 0, 14324 },
        { 17194, "Mind Blast", "spell_shadow_unholyfrenzy", "Cho'Rush the Observer inflicts Shadow damage to a player, but causes a high amount of threat.", 1 },
        { 22884, "Psychic Scream", "spell_shadow_psychicscream", "Cho'Rush the Observer lets out a psychic scream, causing up to 5 nearby players to flee for 4 sec.", 1 },
        { 17139, "Power Word: Shield", "spell_holy_powerwordshield", "Cho'Rush the Observer wraps an ally in a shield that lasts up to 30 sec., absorbing a maximum of 274 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks.", 1 },
        { 11642, "Heal", "spell_holy_heal", "Cho'Rush the Observer calls upon Holy magic to heal an ally.", 1 },
    },
}

A.DireMaulWest = {
    ["Tendris Warpwood"] = {
        { 5568, "Trample", "spell_nature_natureswrath", "Tendris Warpwood inflicts normal damage plus 8 to nearby players." },
        { 22994, "Entangle", "spell_nature_stranglevines", "Tendris Warpwood entangles a player in roots, inflicting Nature damage every 3 sec. and immobilizing them for up to 10 sec." },
        { 22924, "Grasping Vines", "spell_nature_earthquake", "Tendris Warpwood inflicts Physical damage to nearby players, knocking them down and immobilizing them for 10 sec." },
        { 22916, "Uppercut", "inv_gauntlets_05", "Tendris Warpwood inflicts normal damage plus 50 to a player, knocking them back." },
    },
    ["Illyanna Ravenoak"] = {
        { 22908, "Volley", "ability_marksmanship", "Continuously fires a volley of ammo at the target area, causing 300 Arcane damage to player targets within 8 yards every second for 6 sec." },
        { 22910, "Immolation Trap", "spell_fire_flameshock", "Place a fire trap that will burn the first player to approach for 690 Fire damage over 15 sec. Trap will exist for 1 min. Traps can only be placed when out of combat. Only one trap can be active at a time." },
        { 22914, "Concussive Shot", "spell_frost_stun", "Dazes a player, reducing its movement speed by 50% for 3 sec." },
        { 20904, "Aimed Shot", "inv_spear_07", "An aimed shot that increases ranged damage by 350. Aimed Shot shares its cooldown with Multi-Shot." },
    },
    ["Magister Kalendris"] = {
        { 7645, "Dominate Mind", "spell_shadow_shadowworddominate", "Magister Kalendris takes control of a humanoid player up to level 25 for 10 sec., but increases the time between its attacks by 100%." },
        { 15587, "Mind Blast", "spell_shadow_unholyfrenzy", "Magister Kalendris inflicts Shadow damage to a player, but causes a high amount of threat." },
        { 22919, "Mind Flay", "spell_shadow_siphonmana", "Magister Kalendris inflicts Shadow damage to a player and reduces its movement speed for 3 sec." },
        { 15654, "Shadow Word: Pain", "spell_shadow_shadowwordpain", "Magister Kalendris utters a word of darkness, inflicting Shadow damage to a player every 3 sec. for 18 sec." },
        { 22917, "Shadowform", "spell_shadow_summonvoidwalker", "Magister Kalendris assumes a Shadowform, increasing Shadow damage dealt by 40% and reducing melee damage taken by 40%. Shadowform lasts until cancelled." },
    },
    ["Immol'thar"] = {
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Immol'thar increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 22899, "Eye of Immol'thar", "spell_shadow_detectinvisibility", nil },
        { 16128, "Infected Bite", "spell_shadow_callofbone", "Immol'thar inflicts Nature damage to a player every 10 sec. and increases the Physical damage it takes for 3 min." },
        { 22950, "Portal of Immol'thar", "spell_arcane_portalironforge", nil },
        { 5568, "Trample", "spell_nature_natureswrath", "Immol'thar inflicts normal damage plus 8 to nearby players." },
    },
    ["Prince Tortheldrin"] = {
        { 22920, "Arcane Blast", "spell_shadow_deathpact", "Prince Tortheldrin blasts a player with Arcane magic, inflicting normal damage plus 5847 and knocking the player back." },
        { 20537, "Counterspell", "spell_frost_iceshock", "Counters a player's spell, preventing the player from casting that spell again for 15 sec. Generates a high amount of threat." },
        { 22995, "Summon", "spell_arcane_portalironforge", nil },
        { 15589, "Whirlwind", "ability_whirlwind", nil },
    },
}

A.ExcavationSite = {
    ["Saltspine"] = {
        { 3604, "Tendon Rip", "ability_criticalstrike", "Saltspine reduces a player's movement speed by 71% for 8 sec." },
        { 1316382, "Dust Storm", "spell_shadow_mindsteal", "Saltspine kicks up dust, inflicting 35 Physical damage to players within 10 yds and reducing hit chance with attacks by 25%." },
    },
    ["Shadetooth"] = {
        { 14100, "Terrifying Roar", "ability_devour", "Shadetooth causes nearby players to flee in fear for 5 sec." },
        { 1284435, "Enrage", "spell_shadow_unholyfrenzy", nil },
        { 12054, "Rend", "ability_gouge", "Shadetooth inflicts Physical damage to a player every 3 sec. for 15 sec." },
        { 3427, "Infected Wound", "spell_nature_nullifydisease", "Shadetooth increases the Physical damage taken by a player by 21 for 5 min." },
    },
    ["Relic Guardian"] = {
        { 8078, "Thunderclap", "spell_nature_thunderclap", "Relic Guardian inflicts 24 to 26 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec." },
        { 8374, "Arcing Smash", "ability_warrior_cleave", "Relic Guardian lashes out in a vicious arc, inflicting damage to players in a cone in front of him." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Relic Guardian inflicts normal damage plus 30 to a player and knocks it back." },
        { 11876, "War Stomp", "ability_bullrush", "Relic Guardian inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec." },
    },
}

A.Gnomeregan = {
    ["Electrocutioner 6000"] = {
        { 11082, "Megavolt", "spell_nature_chainlightning", "Electrocutioner 6000 inflicts 5 Nature damage to players in a cone in front of him." },
        { 11085, "Chain Bolt", "spell_nature_chainlightning", "Electrocutioner 6000 strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 3 targets, causing 147 Nature damage to each." },
        { 11084, "Shock", "spell_nature_wispheal", "Electrocutioner 6000 instantly throws a bolt of lightning at a player, inflicting 269 Nature damage." },
    },
    ["Crowd Pummeler 9-60"] = {
        { 10887, "Crowd Pummel", "inv_gauntlets_04", "Crowd Pummeler 9-60 pummels nearby players for normal damage plus 10 and interrupts any spell being cast 75% of the time for 5 sec." },
        { 8374, "Arcing Smash", "ability_warrior_cleave", "Crowd Pummeler 9-60 lashes out in a vicious arc, inflicting damage to players in a cone in front of him." },
        { 5568, "Trample", "spell_nature_natureswrath", "Crowd Pummeler 9-60 inflicts normal damage plus 8 to nearby players." },
    },
    ["Mekgineer Thermaplugg"] = {
        { 11130, "Knock Away", "inv_gauntlets_05", "Mekgineer Thermaplugg inflicts normal damage plus 30 to nearby players and knocks them back." },
    },
}

A.HallofThanes = {
    ["Faldrim Anvilmar"] = {
        { 1292602, "Anvilmar's Curse", "achievement_bg_killingblow_startingrock", "Anvilmar causes the player's skin to become like stone, reducing attack speed and casting speed by 20% but also making them immune to Poison and Bleed effects for 10 min." },
        { 13860, "Mind Blast", "spell_shadow_unholyfrenzy", "Faldrim Anvilmar inflicts Shadow damage to a player, but causes a high amount of threat." },
    },
    ["Magmatus"] = {
        { 1293228, "Combust", "spell_fire_incinerate", "Magmatus ignites the target, inflicting 20 Fire damage and additional Fire damage every 2 sec for 12 sec." },
        { 11970, "Fire Nova", "spell_fire_sealoffire", "Magmatus inflicts Fire damage to nearby players." },
    },
    ["Plunder"] = {
        { 11130, "Knock Away", "inv_gauntlets_05", "Plunder inflicts normal damage plus 30 to nearby players and knocks them back." },
    },
    ["Durgen Dirgehammer"] = {
        { 11977, "Rend", "ability_gouge", "Durgen Dirgehammer inflicts Physical damage to a player every 3 sec. for 15 sec." },
        { 19134, "Intimidating Shout", "ability_golemthunderclap", "Durgen Dirgehammer shouts at a player, paralyzing it with terror for 8 sec. and causing all other nearby players to flee in fear." },
    },
}

A.LowerBlackrockSpire = {
    ["Highlord Omokk"] = {
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Highlord Omokk increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 10101, "Knock Away", "inv_gauntlets_05", "Highlord Omokk inflicts normal damage plus 30 to a player and knocks it back." },
        { 5532, "Cleave", "ability_warrior_cleave", "Highlord Omokk inflicts normal damage plus 10 to a player and their nearest ally." },
    },
    ["Shadow Hunter Vosh'gajin"] = {
        { 16098, "Curse of Blood", "spell_shadow_ritualofsacrifice", "Shadow Hunter Vosh'gajin increases the Physical damage taken by nearby players by 2 for 10 min." },
        { 16097, "Hex", "spell_nature_polymorph", "Shadow Hunter Vosh'gajin transforms nearby players into frogs, rendering them unable to attack or cast spells for 10 sec." },
    },
    ["War Master Voone"] = {
        { 16075, "Throw Axe", "inv_axe_08", nil },
        { 3391, "Thrash", "ability_ghoulfrenzy", "War Master Voone gives himself 2 extra attacks." },
        { 10966, "Uppercut", "inv_gauntlets_05", "War Master Voone inflicts normal damage plus 50 to a player, knocking them back." },
        { 15754, "Cleave", "ability_warrior_cleave", "War Master Voone inflicts weapon damage plus 30 to a player and their nearest allies, affecting up to 3 targets." },
        { 15708, "Mortal Strike", "ability_warrior_savageblow", "War Master Voone inflicts 300% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec." },
        { 15615, "Pummel", "inv_gauntlets_04", "War Master Voone pummels a player for 45 damage and interrupts the spell being cast for 5 sec." },
        { 15618, "Snap Kick", "ability_kick", "War Master Voone inflicts 4 damage to a player, stunning them for 2 sec." },
    },
    ["Mother Smolderweb"] = {
        { 16104, "Crystallize", "spell_shadow_teleport", "Mother Smolderweb stuns players in a cone in front of her, rendering them unable to move or attack for 6 sec." },
        { 16468, "Mother's Milk", "ability_creature_poison_02", "Mother Smolderweb poisons nearby players. Until the poison is entirely removed from the bloodstream by a knowledgeable medical professional, it will periodically immobilize a poisoned individual and any nearby allies." },
        { 16103, "Summon Spire Spiderling", "spell_frost_frostshock", nil },
    },
    ["Urok Doomhowl"] = {
        { 16508, "Intimidating Roar", "ability_golemthunderclap", "Urok Doomhowl roars at a player, paralyzing it with terror for 8 sec. and causing all other nearby players to flee in fear." },
        { 16509, "Rend", "ability_gouge", "Urok Doomhowl inflicts Physical damage to a player every 3 sec. for 15 sec." },
        { 15580, "Strike", "ability_rogue_ambush", "Urok Doomhowl strikes at a player, inflicting increased melee damage." },
    },
    ["Quartermaster Zigris"] = {
        { 16497, "Stun Bomb", "spell_fire_selfdestruct", "Quartermaster Zigris hurls a stun bomb, inflicting normal damage plus 1 to all players in a selected area and stunning them for 5 sec." },
        { 15609, "Hooked Net", "ability_ensnare", "Quartermaster Zigris immobilizes nearby players for 10 sec. and inflicts Physical damage." },
        { 15504, "Drink Healing Potion", "spell_holy_heal", "Uses a Holy elixir to heal himself." },
    },
    ["Halycon"] = {
        { 3391, "Thrash", "ability_ghoulfrenzy", "Halycon gives herself 2 extra attacks." },
        { 13443, "Rend", "ability_gouge", "Halycon inflicts Physical damage to a player every 3 sec. for 15 sec." },
    },
    ["Gizrul the Slavener"] = {
        { 16128, "Infected Bite", "spell_shadow_callofbone", "Gizrul the Slavener inflicts Nature damage to a player every 10 sec. and increases the Physical damage it takes for 3 min." },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Gizrul the Slavener increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 20539, "Fatal Bite", "ability_backstab", "Gizrul the Slavener drains 200 health from a player, healing himself for up to twice that amount." },
    },
    ["Overlord Wyrmthalak"] = {
        { 12887, "Sweeping Slam", "ability_devour", "Overlord Wyrmthalak inflicts normal damage plus 50 to players in a cone in front of him, knocking them back." },
        { 19983, "Cleave", "ability_warrior_cleave", "Overlord Wyrmthalak inflicts normal damage plus 50 to a player and their nearest allies, affecting up to 10 targets." },
        { 23511, "Demoralizing Shout", "ability_warrior_warcry", "Overlord Wyrmthalak reduces the melee attack power of nearby players by 40 for 15 sec." },
    },
}

A.Maraudon = {
    ["Noxxion"] = {
        { 21707, "Summon Noxxion's Spawns", "spell_nature_abolishmagic", nil },
        { 21687, "Toxic Volley", "spell_nature_corrosivebreath", "Noxxion inflicts Nature damage to a player." },
        { 10966, "Uppercut", "inv_gauntlets_05", "Noxxion inflicts normal damage plus 50 to a player, knocking them back." },
    },
    ["Razorlash"] = {
        { 11427, "Cleave", "ability_warrior_cleave", "Razorlash inflicts normal damage plus 10 to a player and their nearest allies, affecting up to 3 targets." },
        { 15976, "Puncture", "ability_gouge", "Razorlash inflicts Physical damage to a player every 2 sec. for 10 sec." },
    },
    ["Tinkerer Gizlock"] = {
        { 13183, "Goblin Dragon Gun", "spell_fire_incinerate", "Tinkerer Gizlock deals 66 to 74 Fire damage for 10 sec to all targets in a cone in front of the Engineer. Deals 2 times as much damage to Beasts. That is unless it explodes....." },
        { 6660, "Shoot", "ability_marksmanship", "Tinkerer Gizlock shoots at a player, inflicting Physical damage." },
        { 8858, "Bomb", "spell_fire_selfdestruct", "Bombs all players in a selected area, inflicting Fire damage." },
    },
    ["Lord Vyletongue"] = {
        { 14443, "Multi-Shot", "ability_upgrademoonglaive", "Lord Vyletongue fires a volley of missiles at a player and its nearby allies, striking up to 3 targets for normal damage plus 50." },
        { 1953, "Blink", "spell_arcane_blink", "Lord Vyletongue teleports himself 20 yards forward, unless something is in the way. Also frees himself from Stuns and Immobilizes." },
        { 7964, "Smoke Bomb", "ability_hibernation", "Lord Vyletongue casts a smoke bomb, stunning nearby players for 4 sec." },
    },
    ["Celebras the Cursed"] = {
        { 9739, "Wrath", "spell_nature_lightning", "Celebras the Cursed hurls a bolt of lightning at a player, inflicting Nature damage." },
        { 6913, "Force of Nature", "spell_nature_forceofnature", "Celebras the Cursed summons 3 Forces of Nature to aid him in battle for 1 min." },
        { 12747, "Entangling Roots", "spell_nature_stranglevines", "Celebras the Cursed entangles a player in roots, inflicting Nature damage every 3 sec. and immobilizing them for up to 10 sec." },
        { 21793, "Twisted Tranquility", "spell_nature_tranquility", "Celebras the Cursed deals nature damage to players in an area over 10 sec, slowing their movement by 70% and increasing the time between their attacks by 300%." },
    },
    ["Landslide"] = {
        { 21808, "Summon Shardlings", "spell_nature_earthquake", "Landslide summons Theradrim Shardlings every 2 seconds and stuns players in an area for 8 sec." },
        { 5568, "Trample", "spell_nature_natureswrath", "Landslide inflicts normal damage plus 8 to nearby players." },
        { 18670, "Knock Away", "inv_gauntlets_05", "Landslide inflicts normal damage plus 30 to a player and knocks it back." },
    },
    ["Rotgrip"] = {
        { 15976, "Puncture", "ability_gouge", "Rotgrip inflicts Physical damage to a player every 2 sec. for 10 sec." },
        { 16495, "Fatal Bite", "ability_backstab", "Rotgrip drains 100 health from a player, healing herself for up to twice that amount." },
    },
    ["Princess Theradras"] = {
        { 21869, "Repulsive Gaze", "ability_golemthunderclap", "Princess Theradras roars at a player, paralyzing it with terror for 8 sec. and causing all other nearby players to flee in fear." },
        { 21909, "Dust Field", "spell_nature_cyclone", nil },
        { 21832, "Boulder", "ability_throw", "Princess Theradras hurls a boulder at a player." },
    },
}

A.RagefireChasm = {
    ["Oggleflint"] = {
        { 5532, "Cleave", "ability_warrior_cleave", "Oggleflint inflicts normal damage plus 10 to a player and their nearest ally." },
    },
    ["Taragaman the Hungerer"] = {
        { 10966, "Uppercut", "inv_gauntlets_05", "Taragaman the Hungerer inflicts normal damage plus 50 to a player, knocking them back." },
        { 8349, "Fire Nova", "spell_fire_sealoffire", nil },
    },
    ["Jergosh the Invoker"] = {
        { 348, "Immolate", "spell_fire_immolation", "Jergosh the Invoker burns the player for 11 Fire damage and then an additional 15 Fire damage over 15 sec." },
        { 702, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Physical damage caused by the target is reduced by 4 for 2 min. Only one Curse per Warlock can be active on any one target." },
    },
    ["Bazzalan"] = {
        { 14873, "Sinister Strike", "spell_shadow_ritualofsacrifice", "Bazzalan inflicts normal damage plus 1 to a player." },
        { 744, "Poison", "spell_nature_corrosivebreath", "Bazzalan inflicts Nature damage to a player every 3 sec. for 30 sec." },
    },
}

A.RazorfenDowns = {
    ["Tuten'kash"] = {
        { 12255, "Curse of Tuten'kash", "spell_nature_drowsy", "Tuten'kash reduces the casting speed of nearby players by 15%, and increases the time between their attacks by 18%. Lasts 15 min." },
        { 12252, "Web Spray", "ability_ensnare", "Tuten'kash immobilizes players in a cone in front of him for 10 sec." },
        { 12251, "Virulent Poison", "spell_nature_corrosivebreath", nil },
    },
    ["Plaguemaw the Rotting"] = {
        { 12946, "Putrid Stench", "spell_shadow_callofbone", "Plaguemaw the Rotting reduces nearby players' Strength by 50 and Agility by 50 for 10 sec., as well as preventing them from casting spells." },
        { 11442, "Withered Touch", "spell_shadow_creepingplague", "Diseases a player, inflicting 2 Shadow damage every 10 sec. and draining 2 mana every 10 sec., transferring it to himself. Lasts 3 min." },
    },
    ["Mordresh Fire Eye"] = {
        { 12470, "Fire Nova", "spell_fire_sealoffire", "Mordresh Fire Eye inflicts Fire damage to nearby players." },
        { 12466, "Fireball", "spell_fire_flamebolt", "Mordresh Fire Eye inflicts Fire damage to a player." },
    },
    ["Ragglesnout"] = {
        { 7645, "Dominate Mind", "spell_shadow_shadowworddominate", "Ragglesnout takes control of a humanoid player up to level 25 for 10 sec., but increases the time between its attacks by 100%." },
        { 10892, "Shadow Word: Pain", "spell_shadow_shadowwordpain", "A word of darkness that causes 426 Shadow damage over 18 sec." },
        { 11659, "Shadow Bolt", "spell_shadow_shadowbolt", "Ragglesnout sends a shadowy bolt at the player, causing 140 to 156 Shadow damage." },
        { 12039, "Heal", "spell_holy_heal", "Ragglesnout calls upon Holy magic to heal an ally." },
    },
    ["Glutton"] = {
        { 12627, "Disease Cloud", "spell_nature_abolishmagic", "A cloud of noxious gas inflicts 105 Nature damage every 3 sec to players within 5 yards." },
        { 12795, "Enrage", "spell_shadow_unholyfrenzy", nil },
    },
    ["Amnennar the Coldbringer"] = {
        { 13009, "Amnennar's Wrath", "ability_kick", "Amnennar the Coldbringer knocks a player back." },
        { 12642, "Summon Frost Spectres", "spell_shadow_summonvoidwalker", nil },
        { 15531, "Frost Nova", "spell_frost_frostnova", "Amnennar the Coldbringer inflicts Frost damage to nearby players, immobilizing them for up to 8 sec." },
        { 15530, "Frostbolt", "spell_frost_frostbolt02", "Amnennar the Coldbringer inflicts Frost damage to a player and reduces its movement speed for 4 sec." },
    },
}

A.RazorfenKraul = {
    ["Roogug"] = {
        { 8270, "Summon Earth Rumbler", "spell_nature_earthquake", "Roogug summons 1 Stone Rumbler to accompany himself until dismissed." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Roogug blasts a player with lightning, inflicting Nature damage." },
    },
    ["Aggem Thorncurse"] = {
        { 8286, "Summon Boar Spirit", "spell_magic_polymorphpig", "Aggem Thorncurse summons 1 Boar Spirit to aid him in battle for 4 min." },
        { 14900, "Chain Heal", "spell_nature_healingwavegreater", "Aggem Thorncurse infuses a wounded ally with healing energy that spreads to another nearby ally. The spell affects up to 3 targets, but the healing energy is diminished by 50% for each successive target." },
        { 6192, "Battle Shout", "ability_warrior_battleshout", "Aggem Thorncurse shouts, increasing the melee attack power of all party or raid members within 20 yards by 36. Lasts 3 min." },
    },
    ["Death Speaker Jargba"] = {
        { 14515, "Dominate Mind", "spell_shadow_shadowworddominate", "Death Speaker Jargba takes control of a humanoid player up to level 25 for 15 sec." },
        { 9613, "Shadow Bolt", "spell_shadow_shadowbolt", "Death Speaker Jargba hurls a bolt of dark magic at a player, inflicting Shadow damage." },
    },
    ["Overlord Ramtusk"] = {
        { 15548, "Thunderclap", "spell_nature_thunderclap", "Overlord Ramtusk inflicts 37 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec." },
        { 8259, "Whirling Barrage", "inv_spear_05", "Overlord Ramtusk inflicts normal damage plus 50 to nearby players." },
    },
    ["Agathelos the Raging"] = {
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Agathelos the Raging increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 8260, "Rushing Charge", "ability_warstomp", "Agathelos the Raging increases his movement speed by 180% for 4 sec. and causes it to inflict an additional 610 damage on its first attack." },
    },
    ["Charlga Razorflank"] = {
        { 8361, "Purity", "spell_holy_holybolt", "Charlga Razorflank makes himself immune to all attacks and spells for 2 sec." },
        { 8292, "Chain Bolt", "spell_nature_chainlightning", "Charlga Razorflank strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 3 targets, causing 147 Nature damage to each." },
        { 6077, "Renew", "spell_holy_renew", "Charlga Razorflank heals the target of 205 damage over 15 sec." },
        { 8358, "Mana Spike", "spell_holy_heal", "Charlga Razorflank restores his mana." },
    },
}

A.RuinsofLordaeron = {
    ["Witherfang"] = {
        { 3358, "Leech Poison", "spell_nature_nullifypoison", "Witherfang drains 15 health from a player every 5 sec. over 40 sec., transferring it to himself." },
    },
    ["The Abandoned"] = {
        { 6136, "Chilled", "spell_frost_frostarmor02", "Movement slowed by 30% and time between attacks increased by 25%." },
        { 1266011, "Life Drain", "spell_shadow_lifedrain02", "The Abandoned drains 50 health, transferring it to himself." },
        { 1220855, "Frost Nova", "spell_frost_frostnova", "The Abandoned inflicts Frost damage to nearby players, immobilizing them for up to 8 sec." },
    },
    ["The Baron"] = {
        { 17307, "Knockout", "inv_gauntlets_05", "The Baron inflicts normal damage plus 300 to a player, knocking them back and stunning them for 6 sec." },
    },
    ["Rath'mael"] = {
        { 18399, "Flamestrike", "spell_fire_selfdestruct", "Rath'mael calls down a pillar of flame, burning all players in a selected area and inflicting additional damage every 2 sec. for 8 sec." },
    },
    ["Viktor the Vile"] = {
        { 3358, "Leech Poison", "spell_nature_nullifypoison", "Viktor the Vile drains 15 health from a player every 5 sec. over 40 sec., transferring it to himself." },
    },
    ["Bjork"] = {
        { 1301635, "Anti-Magic Shield", "spell_shadow_antimagicshell", "Bjork creates an anti-magic shell around them granting magic immunity for 3 sec." },
    },
}

A.ScarletMonastery = {
    ["Interrogator Vishas"] = {
        { 9034, "Immolate", "spell_fire_immolation", "Interrogator Vishas burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec." },
    },
    ["Bloodmage Thalnos"] = {
        { 9613, "Shadow Bolt", "spell_shadow_shadowbolt", "Bloodmage Thalnos hurls a bolt of dark magic at a player, inflicting Shadow damage." },
        { 8814, "Flame Spike", "spell_fire_selfdestruct", "Bloodmage Thalnos calls down a pillar of flame, burning all players in a selected area for 93 to 107 Fire damage and an additional 50 damage every 3 sec. for 9 sec." },
        { 12470, "Fire Nova", "spell_fire_sealoffire", "Bloodmage Thalnos inflicts Fire damage to nearby players." },
    },
    ["Houndmaster Loksey"] = {
        { 11549, "Battle Shout", "ability_warrior_battleshout", "Houndmaster Loksey shouts, increasing the melee attack power of all party or raid members within 20 yards by 56. Lasts 3 min." },
        { 6742, "Bloodlust", "spell_nature_bloodlust", "Houndmaster Loksey increases an ally's attack speed by 30% for 30 sec." },
    },
    ["Arcanist Doan"] = {
        { 9438, "Arcane Bubble", "spell_holy_divineintervention", nil },
        { 9433, "Arcane Explosion", "spell_nature_wispsplode", "Arcanist Doan sends out a blast wave of magic, inflicting 192 Arcane damage to nearby players." },
        { 9435, "Detonation", "spell_fire_selfdestruct", nil },
        { 13323, "Polymorph", "spell_nature_polymorph", "Arcanist Doan transforms a player into a sheep, forcing them to wander around for up to 20 sec. While wandering, the sheep cannot attack or cast spells, but regenerates very quickly. Any damage will transform the target back into its normal form. Only one target can be polymorphed at a time. Only works on beasts, dragons, giants, humanoids, and critters." },
        { 8988, "Silence", "spell_holy_silence", "Arcanist Doan silences nearby players, preventing them from casting spells for 10 sec." },
    },
    ["Herod"] = {
        { 8989, "Whirlwind", "ability_whirlwind", "Herod attacks nearby players in a whirlwind of steel that lasts 10 sec., inflicting weapon damage plus 0 every 2 sec. Grants himself temporary magic immunity." },
        { 22540, "Cleave", "ability_warrior_cleave", "Herod inflicts weapon damage plus 20 to a player and their nearest ally." },
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Herod increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 8260, "Rushing Charge", "ability_warstomp", "Herod increases his movement speed by 180% for 4 sec. and causes it to inflict an additional 610 damage on its first attack." },
    },
    ["High Inquisitor Fairbanks"] = {
        { 8282, "Curse of Blood", "spell_shadow_ritualofsacrifice", "High Inquisitor Fairbanks increases the Physical damage taken by a player by 1 for 10 min." },
        { 12039, "Heal", "spell_holy_heal", "High Inquisitor Fairbanks calls upon Holy magic to heal an ally." },
        { 11647, "Power Word: Shield", "spell_holy_powerwordshield", "High Inquisitor Fairbanks wraps himself in a shield that lasts up to 30 sec., absorbing a maximum of 781 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks." },
        { 8399, "Sleep", "spell_nature_sleep", "High Inquisitor Fairbanks puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them." },
        { 12096, "Fear", "spell_shadow_possession", "High Inquisitor Fairbanks strikes fear in a player, causing them to flee in terror for up to 8 sec. Only 1 target can be feared at a time." },
    },
    ["High Inquisitor Whitemane"] = {
        { 0, "Scarlet Commander Mograine", nil, nil, 0, 3976 },
        { 8990, "Retribution Aura", "spell_holy_auraoflight", "Scarlet Commander Mograine causes 3 Holy damage to any creature that strikes a nearby party member. Players may only have one aura on them per paladin at any one time. The aura lasts until cancelled.", 1 },
        { 853, "Hammer of Justice", "spell_holy_sealofmight", "Scarlet Commander Mograine stuns the target for 3 sec.", 1 },
        { 14518, "Crusader Strike", "spell_holy_holysmite", "Scarlet Commander Mograine inflicts 50 damage to a player and increases the Holy damage it takes by 20 per Crusader Strike. Can be applied up to 5 times. Lasts 30 sec.", 1 },
        { 642, "Divine Shield", "spell_holy_divineintervention", "Scarlet Commander Mograine protects himself from all damage and spells for 10 sec, but reduces all damage them deal by 50%. Applies Forbearance for 1 min. Cannot be cast while Forbearance is active.", 1 },
        { 0, "High Inquisitor Whitemane", nil, nil, 0, 3977 },
        { 9481, "Holy Smite", "spell_holy_holysmite", "High Inquisitor Whitemane smites a player, inflicting Holy damage.", 1 },
        { 12039, "Heal", "spell_holy_heal", "High Inquisitor Whitemane calls upon Holy magic to heal an ally.", 1 },
        { 9256, "Deep Sleep", "spell_nature_sleep", "High Inquisitor Whitemane puts nearby players to sleep for up to 10 sec. Any damage caused will awaken them.", 1 },
        { 22187, "Power Word: Shield", "spell_holy_powerwordshield", "High Inquisitor Whitemane wraps an ally in a shield that lasts up to 30 sec., absorbing a maximum of 206 Physical or magical damage. While the shield holds, spells will not be interrupted by Physical attacks.", 1 },
        { 9232, "Scarlet Resurrection", "spell_holy_resurrection", nil, 1 },
    },
}

A.Scholomance = {
    ["Kirtonos the Herald"] = {
        { 12889, "Curse of Tongues", "spell_shadow_curseoftounges", "Kirtonos the Herald forces nearby players to speak in Demonic, reducing their casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target." },
        { 8379, "Disarm", "ability_warrior_disarm", "Kirtonos the Herald disarms a player, forcing them to stop wielding its weapon for 10 sec." },
        { 14515, "Dominate Mind", "spell_shadow_shadowworddominate", "Kirtonos the Herald takes control of a humanoid player up to level 25 for 15 sec." },
        { 6016, "Pierce Armor", "spell_shadow_vampiricaura", "Kirtonos the Herald reduces a player's armor by 50% for 20 sec." },
        { 17228, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Kirtonos the Herald hurls missiles of dark magic, inflicting Shadow damage to nearby players." },
        { 18144, "Swoop", "ability_warrior_cleave", "Kirtonos the Herald inflicts normal damage plus 54 to players in a cone in front of him, stunning them for 2 sec." },
        { 12882, "Wing Flap", "spell_nature_earthbind", "Kirtonos the Herald strikes players in a cone in front of him, knocking them back." },
    },
    ["Jandice Barov"] = {
        { 17773, "Summon Illusions", "spell_shadow_auraofdarkness", "Jandice Barov summons 15 illusions to aid her in combat and distract the player. Illusions last 30 sec." },
        { 16098, "Curse of Blood", "spell_shadow_ritualofsacrifice", "Jandice Barov increases the Physical damage taken by nearby players by 2 for 10 min." },
        { 8994, "Banish", "spell_shadow_cripple", "Jandice Barov banishes a player, preventing all action but making them invulnerable for up to 15 sec. Only one target can be banished at a time." },
    },
    ["Rattlegore"] = {
        { 10101, "Knock Away", "inv_gauntlets_05", "Rattlegore inflicts normal damage plus 30 to a player and knocks it back." },
        { 11876, "War Stomp", "ability_bullrush", "Rattlegore inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec." },
        { 18368, "Strike", "ability_rogue_ambush", "Rattlegore strikes at a player, inflicting increased melee damage." },
    },
    ["Marduk Blackpool"] = {
        { 11609, "Cleave", "ability_warrior_cleave", "Marduk Blackpool makes a sweeping attack that inflicts weapon damage plus 32 to the target and a second nearby player." },
        { 17695, "Defiling Aura", "spell_shadow_unholystrength", "Marduk Blackpool surrounds himself with an aura that periodically reduces the Shadow resistance of nearby players by 100. The aura lasts until cancelled." },
        { 12040, "Shadow Shield", "spell_shadow_antishadow", "Marduk Blackpool surrounds himself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers." },
    },
    ["Vectus"] = {
        { 13021, "Blast Wave", "spell_holy_excorcism_02", "A wave of flame radiates outward from himself, damaging all players caught within the blast for 464 to 545 Fire damage, and Dazing them for 50% reduced movement speed for 6 sec." },
        { 10216, "Flamestrike", "spell_fire_selfdestruct", "Vectus calls down a pillar of fire, burning all players within the area for 384 to 468 Fire damage and an additional 332 Fire damage over 8 sec. Only one Flamestrike can be active per Mage at a time." },
    },
    ["Ras Frostwhisper"] = {
        { 12096, "Fear", "spell_shadow_possession", "Ras Frostwhisper strikes fear in a player, causing them to flee in terror for up to 8 sec. Only 1 target can be feared at a time." },
        { 18099, "Chill Nova", "spell_frost_frostnova", "Ras Frostwhisper blasts nearby players for Frost damage, knocking them back and reducing their movement speed for up to 10 sec." },
        { 18100, "Frost Armor", "spell_frost_frostarmor02", "Ras Frostwhisper encases himself in a layer of frost that lasts 30 min. The thick ice increases armor by 12, slows melee attackers' movement to 40%, and increases the time between their attacks by 100%." },
        { 8398, "Frostbolt Volley", "spell_frost_frostbolt02", "Ras Frostwhisper inflicts 1321 to 1403 Frost damage to nearby players, reducing their movement speed by 50% for 8 sec." },
        { 18763, "Freeze", "spell_frost_glacier", "Ras Frostwhisper stuns a player and inflicts Frost damage every 3 sec. for 15 sec." },
        { 11130, "Knock Away", "inv_gauntlets_05", "Ras Frostwhisper inflicts normal damage plus 30 to nearby players and knocks them back." },
    },
    ["Instructor Malicia"] = {
        { 13747, "Slow", "spell_nature_slow", "Instructor Malicia increases the time between nearby players' attacks by 54% and slows their movement by 60% for 10 sec." },
        { 18376, "Corruption", "spell_shadow_abominationexplosion", "Instructor Malicia corrupts nearby players, inflicting Shadow damage every 3 sec. for 24 sec." },
        { 8362, "Renew", "spell_holy_renew", "Instructor Malicia heals an ally for 5 damage every 3 sec. for 20 sec." },
        { 6064, "Heal", "spell_holy_heal02", "Heal their target for 634 to 713." },
        { 5137, "Call of the Grave", "spell_shadow_chilltouch", "Instructor Malicia inflicts 10 Shadow damage to a player after 60 sec." },
    },
    ["Doctor Theolen Krastinov"] = {
        { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Doctor Theolen Krastinov increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
        { 11574, "Rend", "ability_gouge", "Wounds the target causing them to bleed for 147 damage over 21 sec." },
        { 11130, "Knock Away", "inv_gauntlets_05", "Doctor Theolen Krastinov inflicts normal damage plus 30 to nearby players and knocks them back." },
    },
    ["Lorekeeper Polkelt"] = {
        { 18149, "Volatile Infection", "spell_holy_harmundeadaura", "Infects a player for 2 min., causing them to inflict 9 Nature damage to its nearby allies every 15 sec." },
        { 8245, "Corrosive Acid", "spell_nature_acid_01", "Lorekeeper Polkelt reduces the armor of nearby players by 16 for 5 min." },
        { 5413, "Noxious Catalyst", "spell_holy_harmundeadaura", "Lorekeeper Polkelt reduces a player's Nature resistance by 3 for 2 min." },
    },
    ["The Ravenian"] = {
        { 15550, "Trample", "spell_nature_natureswrath", "The Ravenian inflicts Physical damage to nearby players." },
        { 17963, "Sundering Cleave", "ability_warrior_sunder", "The Ravenian hacks at the armor of a player and its nearby allies, affecting up to 3 targets. A target's armor is reduced by 24 per Sunder Armor. Can be applied up to 5 times. Lasts 30 sec." },
        { 11130, "Knock Away", "inv_gauntlets_05", "The Ravenian inflicts normal damage plus 30 to nearby players and knocks them back." },
        { 20569, "Cleave", "ability_warrior_cleave", "The Ravenian makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player." },
    },
    ["Lord Alexei Barov"] = {
        { 17820, "Veil of Shadow", "spell_shadow_gathershadows", "Lord Alexei Barov reduces healing effects for nearby players by 75% for 15 sec." },
        { 17467, "Unholy Aura", "spell_shadow_unholystrength", "Lord Alexei Barov causes himself to automatically inflict 150 Shadow damage every 2 sec. to nearby players. The aura lasts until cancelled." },
        { 25309, "Immolate", "spell_fire_immolation", "Lord Alexei Barov burns the player for 170 Fire damage and then an additional 275 Fire damage over 15 sec." },
    },
    ["Lady Illucia Barov"] = {
        { 14515, "Dominate Mind", "spell_shadow_shadowworddominate", "Lady Illucia Barov takes control of a humanoid player up to level 25 for 15 sec." },
        { 12542, "Fear", "spell_shadow_possession", "Lady Illucia Barov strikes fear in a player, causing them to flee in terror for 4 sec. Only 1 target can be feared at a time." },
        { 12528, "Silence", "spell_holy_silence", "Lady Illucia Barov silences nearby players, preventing them from casting spells for 10 sec." },
        { 18671, "Curse of Agony", "spell_shadow_curseofsargeras", "Lady Illucia Barov curses nearby players with agony, inflicting Shadow damage every 3 sec. for 30 sec. Only one curse per warlock can be active on any one target." },
        { 17289, "Shadow Shock", "spell_shadow_shadowbolt", "Lady Illucia Barov instantly lashes a player with dark magic, inflicting Shadow damage." },
    },
    ["Darkmaster Gandling"] = {
        { 17950, "Shadow Portal", "spell_shadow_sealofkings", "Darkmaster Gandling teleports a player to one of 6 locations within Scholomance." },
        { 18702, "Curse of the Darkmaster", "spell_shadow_antishadow", "Darkmaster Gandling reduces a player's Strength by 50 and Stamina by 50 for 1 min." },
        { 12040, "Shadow Shield", "spell_shadow_antishadow", "Darkmaster Gandling surrounds himself with a shield woven of Shadow magic. The shield lasts 30 sec., absorbs up to 200 Physical or magical damage, and inflicts 10 damage to melee attackers." },
        { 25346, "Arcane Missiles", "spell_nature_starfall", "Launches an Arcane Missile at the player, causing 213 Arcane damage." },
    },
}

A.ShadowfangKeep = {
    ["Rethilgore"] = {
        { 7295, "Soul Drain", "spell_shadow_lifedrain02", "Rethilgore immobilizes a player for 10 sec. and drains 35 health, transferring it to himself." },
    },
    ["Razorclaw the Butcher"] = {
        { 7485, "Butcher Drain", "spell_shadow_siphonmana", nil },
    },
    ["Baron Silverlaine"] = {
        { 7068, "Veil of Shadow", "spell_shadow_gathershadows", "Baron Silverlaine reduces healing effects for a player by 75% for 15 sec." },
    },
    ["Commander Springvale"] = {
        { 1026, "Holy Light", "spell_holy_holybolt", "Commander Springvale heals a friendly target for 279 to 319." },
        { 5588, "Hammer of Justice", "spell_holy_sealofmight", "Commander Springvale stuns the target for 4 sec." },
        { 7074, "Screams of the Past", "spell_shadow_impphaseshift", "Commander Springvale silences nearby players, preventing them from casting spells for 5 sec." },
    },
    ["Odo the Blindwatcher"] = {
        { 7481, "Howling Rage", "ability_bullrush", nil },
        { 6713, "Disarm", "ability_warrior_disarm", "Odo the Blindwatcher disarms a player, forcing them to stop wielding its weapon for 6 sec." },
        { 7145, "Diving Sweep", "ability_warrior_cleave", "Odo the Blindwatcher inflicts normal damage plus 30 to a player and their nearest allies, affecting up to 3 targets." },
    },
    ["Fenrus the Devourer"] = {
        { 7125, "Toxic Saliva", "spell_nature_corrosivebreath", "Fenrus the Devourer inflicts 17 Nature damage to a player every 6 sec. Also drains 20 mana every 6 sec., transferring it to himself. Lasts 2 min." },
    },
    ["Wolf Master Nandos"] = {
        { 7488, "Call Slavering Worg", "spell_shadow_chilltouch", "Wolf Master Nandos summons 1 Slavering Worg to aid him in battle for 4 min." },
        { 7487, "Call Bleak Worg", "spell_shadow_chilltouch", "Wolf Master Nandos summons 1 Bleak Worg to aid him in battle for 4 min." },
        { 7489, "Call Lupine Horror", "spell_shadow_chilltouch", "Wolf Master Nandos summons 1 Lupine Horror to aid him in battle for 4 min." },
    },
    ["Archmage Arugal"] = {
        { 7621, "Arugal's Curse", "spell_shadow_gathershadows", "Archmage Arugal transforms a player into a Shadowfang Glutton, enslaving it to his will for 10 sec." },
        { 7587, "Shadow Port", "spell_shadow_antishadow", nil },
        { 7803, "Thundershock", "spell_lightning_lightningbolt01", "Archmage Arugal inflicts 75 Nature damage to nearby players, stunning them for 5 sec." },
        { 22709, "Void Bolt", "spell_shadow_shadowbolt", "Archmage Arugal sends a bolt of dark magic at a player, inflicting 1000 Shadow damage." },
    },
}

A.StratholmeMainGate = {
    ["Hearthsinger Forresten"] = {
        { 16798, "Enchanting Lullaby", "spell_shadow_soothingkiss", "Lulls a player to sleep for up to 10 sec. Any damage caused will awaken the target. Only one target can be asleep at a time." },
        { 14443, "Multi-Shot", "ability_upgrademoonglaive", "Hearthsinger Forresten fires a volley of missiles at a player and its nearby allies, striking up to 3 targets for normal damage plus 50." },
    },
    ["Timmy the Cruel"] = {
        { 8599, "Enrage", "spell_shadow_unholyfrenzy", nil },
        { 17470, "Ravenous Claw", "ability_ghoulfrenzy", "Timmy the Cruel drains 1000 health from a player, transferring it to himself." },
    },
    ["Malor the Zealous"] = {
        { 12734, "Ground Smash", "spell_holy_fistofjustice", "Malor the Zealous inflicts Physical damage to nearby players, stunning them for 3 sec." },
        { 17233, "Lay on Hands", "spell_holy_layonhands", "Malor the Zealous heals an ally for an amount equal to his maximum health. Drains all of his remaining mana when used." },
    },
    ["Cannon Master Willey"] = {
        { 17279, "Summon Crimson Rifleman", "spell_nature_purge", nil },
        { 10101, "Knock Away", "inv_gauntlets_05", "Cannon Master Willey inflicts normal damage plus 30 to a player and knocks it back." },
    },
    ["Archivist Galford"] = {
        { 17293, "Burning Winds", "spell_nature_cyclone", "Archivist Galford stuns a player and inflicts 1600 Fire damage over 8 sec." },
        { 17366, "Fire Nova", "spell_fire_sealoffire", "Archivist Galford inflicts Fire damage to nearby players." },
    },
    ["Balnazzar"] = {
        { 0, "Grand Crusader Dathrohan", nil, nil, 0, 10812 },
        { 17286, "Crusader's Hammer", "spell_holy_sealofmight", "Grand Crusader Dathrohan stuns nearby players, rendering them unable to move or attack for 4 sec.", 1 },
        { 0, "Balnazzar", nil, nil, 0, 10813 },
        { 17405, "Domination", "spell_shadow_shadowworddominate", "Balnazzar takes control of a humanoid player up to level 25 for 15 sec.", 1 },
        { 17399, "Shadow Shock", "spell_shadow_shadowbolt", "Balnazzar instantly lashes nearby players with dark magic, inflicting Shadow damage.", 1 },
        { 12098, "Sleep", "spell_nature_sleep", "Balnazzar puts a player to sleep for up to 20 sec. Any damage caused will awaken the target. Only one target can be asleep at a time.", 1 },
        { 13704, "Psychic Scream", "spell_shadow_psychicscream", "Balnazzar lets out a psychic scream, causing up to 5 nearby players to flee for 6 sec.", 1 },
        { 18647, "Banish", "spell_shadow_cripple", "Balnazzar banishes the player target, preventing all action but making them invulnerable for up to 30 sec. Only one target can be banished at a time. Only works on Demons and Elementals.", 1 },
    },
}

A.StratholmeServiceEntrance = {
    ["Magistrate Barthilas"] = {
        { 16793, "Draining Blow", "spell_shadow_chilltouch", "Magistrate Barthilas drains 250 health from a player, transferring it to himself." },
        { 10887, "Crowd Pummel", "inv_gauntlets_04", "Magistrate Barthilas pummels nearby players for normal damage plus 10 and interrupts any spell being cast 75% of the time for 5 sec." },
        { 16791, "Furious Anger", "spell_shadow_unholyfrenzy", nil },
        { 14099, "Mighty Blow", "inv_gauntlets_05", "Magistrate Barthilas inflicts normal damage plus 25 to a player, knocking them back." },
    },
    ["Baroness Anastari"] = {
        { 17244, "Possess", "spell_shadow_charm", "Baroness Anastari takes control of a humanoid player up to level 100 for 2 min. and increases its maximum health by 2000%." },
        { 16565, "Banshee Wail", "spell_shadow_shadowbolt", "Wails with anguish, inflicting Shadow damage to a player." },
        { 16867, "Banshee Curse", "spell_nature_drowsy", "Baroness Anastari reduces nearby players' chance to hit with attacks by 10% for 12 sec." },
    },
    ["Nerub'enkan"] = {
        { 17235, "Raise Undead Scarab", "spell_shadow_contagion", nil },
        { 4962, "Encasing Webs", "spell_nature_earthbind", "Nerub'enkan immobilizes a player and increases the time between its attacks by 100% for 6 sec." },
        { 6016, "Pierce Armor", "spell_shadow_vampiricaura", "Nerub'enkan reduces a player's armor by 50% for 20 sec." },
    },
    ["Maleki the Pallid"] = {
        { 16869, "Ice Tomb", "spell_frost_glacier", "Maleki the Pallid stuns a player, rendering it unable to move or attack for 10 sec." },
        { 17620, "Drain Life", "spell_shadow_lifedrain02", "Maleki the Pallid drains 240 health from a player over 5 sec., transferring it to himself." },
        { 13322, "Frostbolt", "spell_frost_frostbolt02", "Maleki the Pallid inflicts Frost damage to a player and reduces its movement speed for 2 sec." },
    },
    ["Ramstein the Gorger"] = {
        { 17307, "Knockout", "inv_gauntlets_05", "Ramstein the Gorger inflicts normal damage plus 300 to a player, knocking them back and stunning them for 6 sec." },
        { 5568, "Trample", "spell_nature_natureswrath", "Ramstein the Gorger inflicts normal damage plus 8 to nearby players." },
        { 17687, "Flurry", "ability_ghoulfrenzy", nil },
    },
    ["Baron Rivendare"] = {
        { 16856, "Mortal Strike", "ability_warrior_savageblow", "Baron Rivendare inflicts 200% weapon damage and leaves the target wounded, reducing the effectiveness of any healing by 50% for 5 sec." },
        { 15496, "Cleave", "ability_warrior_cleave", "Baron Rivendare inflicts weapon damage plus 10 to a player and their nearest ally." },
        { 17467, "Unholy Aura", "spell_shadow_unholystrength", "Baron Rivendare causes himself to automatically inflict 150 Shadow damage every 2 sec. to nearby players. The aura lasts until cancelled." },
        { 17393, "Shadow Bolt", "spell_shadow_shadowbolt", "Baron Rivendare hurls a bolt of dark magic at a player, inflicting Shadow damage." },
    },
}

A.SunkenTemple = {
    ["Atal'alarion"] = {
        { 6524, "Ground Tremor", "spell_nature_earthquake", "Atal'alarion stuns nearby players, rendering them unable to move or attack for 2 sec." },
        { 12887, "Sweeping Slam", "ability_devour", "Atal'alarion inflicts normal damage plus 50 to players in a cone in front of him, knocking them back." },
    },
    ["Dreamscythe"] = {
        { 12533, "Acid Breath", "spell_nature_acid_01", "Dreamscythe inflicts 10 Nature damage and an additional 2 damage every 5 sec. to players in a cone in front of him. Lasts 45 sec." },
        { 12882, "Wing Flap", "spell_nature_earthbind", "Dreamscythe strikes players in a cone in front of him, knocking them back." },
    },
    ["Weaver"] = {
        { 12533, "Acid Breath", "spell_nature_acid_01", "Weaver inflicts 10 Nature damage and an additional 2 damage every 5 sec. to players in a cone in front of him. Lasts 45 sec." },
        { 12882, "Wing Flap", "spell_nature_earthbind", "Weaver strikes players in a cone in front of him, knocking them back." },
    },
    ["Avatar of Hakkar"] = {
        { 12888, "Cause Insanity", "spell_shadow_shadowworddominate", "Drives a player target temporarily insane, speeding its attacks by 50% and its movement by 80%, as well as causing them to attack its own allies for 6 sec." },
        { 12889, "Curse of Tongues", "spell_shadow_curseoftounges", "Avatar of Hakkar forces nearby players to speak in Demonic, reducing their casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target." },
        { 25852, "Lash", "ability_criticalstrike", "Avatar of Hakkar stuns a player for 2 sec. and has a chance to disarm." },
    },
    ["Jammal'an the Prophet"] = {
        { 0, "Jammal'an the Prophet", nil, nil, 0, 5710 },
        { 12480, "Hex of Jammal'an", "spell_shadow_antishadow", nil, 1 },
        { 8376, "Earthgrab Totem", "spell_nature_naturetouchdecay", "Jammal'an the Prophet summons an Earthgrab Totem that lasts 30 sec. and periodically immobilizes nearby players.", 1 },
        { 12468, "Flamestrike", "spell_fire_selfdestruct", "Jammal'an the Prophet calls down a pillar of flame, burning all players in a selected area and inflicting additional damage every 2 sec. for 8 sec.", 1 },
        { 12492, "Healing Wave", "spell_nature_magicimmunity", "Jammal'an the Prophet calls upon Nature magic to heal an ally.", 1 },
        { 0, "Ogom the Wretched", nil, nil, 0, 5711 },
        { 12493, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Ogom the Wretched reduces the Physical damage dealt by a player by 1 for 2 min. Only one curse per warlock can be active on any one target.", 1 },
        { 12471, "Shadow Bolt", "spell_shadow_shadowbolt", "Ogom the Wretched hurls a bolt of dark magic at a player, inflicting Shadow damage.", 1 },
        { 11639, "Shadow Word: Pain", "spell_shadow_shadowwordpain", "Ogom the Wretched utters a word of darkness, inflicting Shadow damage to a player every 3 sec. for 18 sec.", 1 },
    },
    ["Morphaz"] = {
        { 12533, "Acid Breath", "spell_nature_acid_01", "Morphaz inflicts 10 Nature damage and an additional 2 damage every 5 sec. to players in a cone in front of him. Lasts 45 sec." },
        { 12882, "Wing Flap", "spell_nature_earthbind", "Morphaz strikes players in a cone in front of him, knocking them back." },
    },
    ["Hazzas"] = {
        { 12533, "Acid Breath", "spell_nature_acid_01", "Hazzas inflicts 10 Nature damage and an additional 2 damage every 5 sec. to players in a cone in front of him. Lasts 45 sec." },
        { 12882, "Wing Flap", "spell_nature_earthbind", "Hazzas strikes players in a cone in front of him, knocking them back." },
    },
    ["Shade of Eranikus"] = {
        { 12890, "Deep Slumber", "spell_shadow_cripple", "Lulls a player into a deep sleep for 15 sec., rendering it unable to act, but also making them invulnerable." },
        { 12891, "Acid Breath", "spell_nature_acid_01", "Shade of Eranikus inflicts 10 Nature damage and an additional 2 damage every 5 sec. to players in a cone in front of him. Lasts 45 sec." },
        { 11876, "War Stomp", "ability_bullrush", "Shade of Eranikus inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec." },
    },
}

A.TheDrownedCity = {
    ["Zul'Alai"] = {
        { 1282504, "Monstrous Slam", "ability_smash", "Zul'Alai inflicts 70 Physical damage to all nearby players, stunning them for 5.2 sec." },
        { 1282511, "Undying Oath", "achievement_boss_trollgore", "Zul'Alai increases attack speed by 30% and heals himself for 3% of maximum health every 5 sec." },
        { 1282519, "Rotted Strike", "inv_weapon_hand_30", "Zul'Alai inflicts 47 to 53 Physical damage to nearby players, increasing the time between their attacks by 40% and slowing their movement by 40% for 10 sec." },
    },
    ["Zin'aka"] = {
        { 1290533, "Thrash", "ability_ghoulfrenzy", "Zin'aka gives himself 2 extra attacks." },
    },
    ["Var'Taka"] = {
        { 15284, "Cleave", "ability_warrior_cleave", "Var'Taka inflicts weapon damage plus 10 to a player and their nearest allies, affecting up to 3 targets." },
        { 1282615, "Harpoon", "ability_hunter_harpoon", "Var'taka throws his harpoon at a random player, inflicting 40 Physical damage and pulling them to his location." },
    },
}

A.TheStockade = {
    ["Targorr the Dread"] = {
        { 8599, "Enrage", "spell_shadow_unholyfrenzy", nil },
        { 3391, "Thrash", "ability_ghoulfrenzy", "Targorr the Dread gives himself 2 extra attacks." },
    },
    ["Kam Deepfury"] = {
        { 7164, "Defensive Stance", "ability_warrior_defensivestance", "Kam Deepfury assumes a defensive stance that generates rage when the warrior is hit, as well as reducing rage decay while the warrior is out of combat. Lasts 3 min." },
        { 3419, "Improved Blocking", "spell_fire_firearmor", "Kam Deepfury increases his chance to block by 75% for 6 sec." },
        { 8242, "Shield Slam", "ability_warrior_shieldbash", "Kam Deepfury inflicts 20 damage to a player, stunning them for 2 sec." },
    },
    ["Hamhock"] = {
        { 6742, "Bloodlust", "spell_nature_bloodlust", "Hamhock increases an ally's attack speed by 30% for 30 sec." },
        { 421, "Chain Lightning", "spell_nature_chainlightning", "Hamhock hurls a lightning bolt at the player, dealing 208 to 236 Nature damage and then jumping to additional nearby players. Each jump reduces the damage by 30%. Affects 3 total targets." },
    },
    ["Dextren Ward"] = {
        { 5246, "Intimidating Shout", "ability_golemthunderclap", "Dextren Ward shouts, causing the targeted player to cower in fear. Up to 5 players within 8 yds will flee in fear. Lasts 8 sec." },
        { 11976, "Strike", "ability_rogue_ambush", "Dextren Ward strikes at a player, inflicting weapon damage plus 5." },
    },
    ["Bazil Thredd"] = {
        { 9128, "Battle Shout", "ability_warrior_battleshout", "Bazil Thredd increases the melee attack power of nearby allies by 4 for 2 min." },
        { 7964, "Smoke Bomb", "ability_hibernation", "Bazil Thredd casts a smoke bomb, stunning nearby players for 4 sec." },
    },
}

A.Uldaman = {
    ["Revelosh"] = {
        { 16033, "Chain Lightning", "spell_nature_chainlightning", "Revelosh strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 20 targets, inflicting greater Nature damage to each successive target." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Revelosh blasts a player with lightning, inflicting Nature damage." },
    },
    ["The Lost Dwarves"] = {
        { 0, "Baelog", nil, nil, 0, 6906 },
        { 0, "Eric \"The Swift\"", nil, nil, 0, 6907 },
        { 20252, "Intercept", "ability_rogue_sprint", "Eric \"The Swift\" charges a player, causing 25 damage and stunning them for 3 sec.", 1 },
        { 0, "Olaf", nil, nil, 0, 6908 },
        { 8242, "Shield Slam", "ability_warrior_shieldbash", "Olaf inflicts 20 damage to a player, stunning them for 2 sec.", 1 },
    },
    ["Ironaya"] = {
        { 8374, "Arcing Smash", "ability_warrior_cleave", "Ironaya lashes out in a vicious arc, inflicting damage to players in a cone in front of him." },
        { 45, "War Stomp", "ability_bullrush", "Ironaya knocks nearby players back." },
        { 18670, "Knock Away", "inv_gauntlets_05", "Ironaya inflicts normal damage plus 30 to a player and knocks it back." },
    },
    ["Obsidian Sentinel"] = {
        { 10072, "Splintered Obsidian", "spell_shadow_burningspirit", nil },
        { 10061, "Summon Obsidian Shard", "spell_shadow_teleport", nil },
    },
    ["Ancient Stone Keeper"] = {
        { 10094, "Sand Storms", "spell_nature_earthbind", "Ancient Stone Keeper summons 1 Sand Storm to aid him in battle for 30 sec." },
        { 10093, "Harsh Winds", "spell_nature_earthbind", nil },
    },
    ["Galgann Firehammer"] = {
        { 9482, "Amplify Flames", "spell_fire_fireball", "Galgann Firehammer increases the Fire damage taken by a player by 100 for 30 sec." },
        { 11969, "Fire Nova", "spell_fire_sealoffire", "Galgann Firehammer inflicts Fire damage to nearby players." },
        { 8053, "Flame Shock", "spell_fire_flameshock", "Galgann Firehammer instantly sears the target with fire, causing 101 Fire damage immediately and 96 Fire damage over 12 sec." },
        { 3356, "Flame Lash", "spell_fire_fireball", "Galgann Firehammer burns a player for 28 to 32 damage and reduces its Fire resistance by 10 for 45 sec." },
    },
    ["Grimlok"] = {
        { 7289, "Shrink", "spell_shadow_antishadow", "Grimlok reduces a player's Strength by 1 and Stamina by 1 for 2 min." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Grimlok blasts a player with lightning, inflicting Nature damage." },
        { 8292, "Chain Bolt", "spell_nature_chainlightning", "Grimlok strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 3 targets, causing 147 Nature damage to each." },
        { 6742, "Bloodlust", "spell_nature_bloodlust", "Grimlok increases an ally's attack speed by 30% for 30 sec." },
    },
    ["Archaedas"] = {
        { 6524, "Ground Tremor", "spell_nature_earthquake", "Archaedas stuns nearby players, rendering them unable to move or attack for 2 sec." },
        { 10252, "Awaken Earthen Guardians", "spell_nature_earthquake", nil },
        { 10258, "Awaken Vault Warder", "spell_nature_earthquake", nil },
    },
}

A.UpperBlackrockSpire = {
    ["Pyroguard Emberseer"] = {
        { 16079, "Fire Nova", "spell_fire_sealoffire", "Pyroguard Emberseer inflicts Fire damage to nearby players." },
        { 16536, "Flame Buffet", "spell_fire_fireball", "Pyroguard Emberseer inflicts 30 Fire damage to a player and increases the Fire damage it takes by 30 for 45 sec." },
    },
    ["Solakar Flamewreath"] = {
        { 16727, "War Stomp", "ability_bullrush", "Solakar Flamewreath inflicts normal damage plus 50 to nearby players, knocking them back and stunning them for 5 sec." },
    },
    ["Goraluk Anvilcrack"] = {
        { 6253, "Backhand", "inv_gauntlets_05", "Backhands a player, stunning them for 2 sec." },
        { 3148, "Head Crack", "ability_thunderbolt", "Goraluk Anvilcrack reduces a player's Stamina by 1 for 20 sec." },
        { 25710, "Heroic Strike", "ability_rogue_ambush", "A strong attack that increases melee damage by 11 and causes a high amount of threat." },
    },
    ["Warchief Rend Blackhand"] = {
        { 0, "Warchief Rend Blackhand", nil, nil, 0, 10429 },
        { 13736, "Whirlwind", "ability_whirlwind", "Warchief Rend Blackhand attacks nearby players in a whirlwind of steel that lasts 2 sec. and inflicts normal damage plus 300.", 1 },
        { 15588, "Thunderclap", "spell_nature_thunderclap", "Warchief Rend Blackhand inflicts 71 to 79 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec.", 1 },
        { 20569, "Cleave", "ability_warrior_cleave", "Warchief Rend Blackhand makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player.", 1 },
        { 0, "Gyth", nil, nil, 0, 10339 },
        { 18798, "Freeze", "spell_frost_glacier", nil, 1 },
        { 20667, "Corrosive Acid Breath", "spell_nature_acid_01", "Gyth shoots a cloud of acidic breath at players in a cone in front of him, reducing their armor and inflicting Nature damage every 5 sec. for 30 sec.", 1 },
        { 9573, "Flame Breath", "spell_fire_fire", "Gyth inflicts 10 Fire damage to players in a cone in front of him.", 1 },
    },
    ["The Beast"] = {
        { 16785, "Flamebreak", "spell_holy_excorcism_02", "The Beast inflicts Fire damage to nearby players, knocking them back." },
        { 16636, "Berserker Charge", "ability_warrior_charge", "The Beast charges at a player, knocking them back and inflicting normal damage plus 300." },
        { 14100, "Terrifying Roar", "ability_devour", "The Beast causes nearby players to flee in fear for 5 sec." },
        { 15570, "Immolate", "spell_fire_immolation", "The Beast burns a player, then inflicts additional Fire damage every 3 sec. for 21 sec." },
        { 16144, "Fire Blast", "spell_fire_fireball", "The Beast inflicts Fire damage to a player." },
        { 16788, "Fireball", "spell_fire_flamebolt", "The Beast inflicts Fire damage to a player." },
    },
    ["General Drakkisath"] = {
        { 16805, "Conflagration", "spell_fire_incinerate", "Sets a player aflame, inflicting 3000 Fire damage over 10 sec. and sending them into a state of panic. While the target is affected, the flames periodically scorch its nearby allies for 300 damage as well." },
        { 20569, "Cleave", "ability_warrior_cleave", "General Drakkisath makes a sweeping attack that inflicts weapon damage plus 50 to the target and a second nearby player." },
        { 9573, "Flame Breath", "spell_fire_fire", "General Drakkisath inflicts 10 Fire damage to players in a cone in front of him." },
        { 8078, "Thunderclap", "spell_nature_thunderclap", "General Drakkisath inflicts 24 to 26 Nature damage to nearby players, increasing the time between their attacks by 33% and slowing their movement by 40% for 10 sec." },
    },
}

A.WailingCaverns = {
    ["Lady Anacondra"] = {
        { 5187, "Healing Touch", "spell_nature_healingtouch", "Lady Anacondra heals a friendly target for 188 to 233." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Lady Anacondra blasts a player with lightning, inflicting Nature damage." },
        { 700, "Sleep", "spell_nature_sleep", "Lady Anacondra puts the player target to sleep for up to 20 sec. Any damage caused will awaken the target. Only one target can be asleep at a time." },
        { 8148, "Thorns Aura", "spell_nature_thorns", "Lady Anacondra causes 20 Nature damage to any creature that strikes a nearby party member. Players may only have one aura on them per paladin at any one time. The aura lasts 1 min." },
    },
    ["Lord Cobrahn"] = {
        { 7965, "Cobrahn Serpent Form", "spell_nature_guardianward", "Shapeshifts into a serpent for 5 min., increasing attack damage by 50, and increasing the time between attacks by 43%." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Lord Cobrahn blasts a player with lightning, inflicting Nature damage." },
        { 5188, "Healing Touch", "spell_nature_healingtouch", "Lord Cobrahn heals a friendly target for 339 to 412." },
        { 8040, "Druid's Slumber", "spell_nature_sleep", "Lord Cobrahn puts the player target to sleep for up to 15 sec. Any hostile action will awaken the target. Only one target can be slept at a time." },
    },
    ["Kresh"] = {
        { 13496, "Dazed", "spell_frost_stun", "Kresh slows the player's movement by 50% for 10 sec." },
    },
    ["Lord Pythas"] = {
        { 5187, "Healing Touch", "spell_nature_healingtouch", "Lord Pythas heals a friendly target for 188 to 233." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Lord Pythas blasts a player with lightning, inflicting Nature damage." },
        { 700, "Sleep", "spell_nature_sleep", "Lord Pythas puts the player target to sleep for up to 20 sec. Any damage caused will awaken the target. Only one target can be asleep at a time." },
        { 8147, "Thunderclap", "spell_nature_thunderclap", "Lord Pythas inflicts 71 to 79 Nature damage to nearby players, increasing the time between their attacks by 43% and slowing their movement by 40% for 10 sec." },
    },
    ["Skum"] = {
        { 6254, "Chained Bolt", "spell_nature_chainlightning", "Skum strikes a player with a lightning bolt that arcs to another nearby player. The spell affects up to 3 targets, causing 30 Nature damage to each." },
    },
    ["Lord Serpentis"] = {
        { 5187, "Healing Touch", "spell_nature_healingtouch", "Lord Serpentis heals a friendly target for 188 to 233." },
        { 9532, "Lightning Bolt", "spell_nature_lightning", "Lord Serpentis blasts a player with lightning, inflicting Nature damage." },
        { 700, "Sleep", "spell_nature_sleep", "Lord Serpentis puts the player target to sleep for up to 20 sec. Any damage caused will awaken the target. Only one target can be asleep at a time." },
    },
    ["Verdan the Everliving"] = {
        { 8142, "Grasping Vines", "spell_nature_earthquake", "Verdan the Everliving inflicts Physical damage to nearby players, knocking them down and immobilizing them for 10 sec." },
    },
    ["Mutanus the Devourer"] = {
        { 8150, "Thundercrack", "spell_nature_thunderclap", "Mutanus the Devourer inflicts 100 Nature damage to nearby players, stunning them for 2.5 sec." },
        { 7399, "Terrify", "ability_physical_taunt", "Terrifies a player, causing them to flee in fear for 4 sec. Only 1 target can be terrified at a time." },
        { 7967, "Naralex's Nightmare", "spell_nature_sleep", "Mutanus the Devourer puts the player target to sleep for up to 15 sec. Any hostile action will awaken the target. Only one target can be slept at a time." },
    },
}

A.ZulFarrak = {
    ["Hydromancer Velratha"] = {
        { 12491, "Healing Wave", "spell_nature_magicimmunity", "Hydromancer Velratha calls upon Nature magic to heal an ally." },
        { 12739, "Shadow Bolt", "spell_shadow_shadowbolt", "Hydromancer Velratha hurls a bolt of dark magic at a player, inflicting Shadow damage." },
        { 15245, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Hydromancer Velratha hurls missiles of dark magic, inflicting Shadow damage to nearby players." },
        { 11086, "Ward of Zum'rah", "spell_totem_wardofdraining", "Hydromancer Velratha casts a Ward of Zum'rah totem, which lasts 20 sec. and periodically summons a Skeleton of Zum'rah. Each Skeleton lasts 20 sec." },
    },
    ["Gahz'rilla"] = {
        { 11131, "Icicle", "spell_frost_frostbolt02", "Gahz'rilla shoots a bolt of ice, inflicting 375 Frost damage to a player and slowing its movement by 50% for 10 sec." },
        { 11836, "Freeze Solid", "spell_frost_glacier", "Gahz'rilla stuns a player and inflicts 100 Frost damage every 3 sec. for 10 sec." },
        { 11902, "Gahz'rilla Slam", "ability_devour", "Gahz'rilla inflicts normal damage plus 50 to nearby players and knocks them back." },
    },
    ["Antu'sul"] = {
        { 11894, "Antu'sul's Minion", "temp", nil },
        { 11895, "Healing Wave of Antu'sul", "spell_holy_heal02", "Heal their target for 2400." },
        { 8376, "Earthgrab Totem", "spell_nature_naturetouchdecay", "Antu'sul summons an Earthgrab Totem that lasts 30 sec. and periodically immobilizes nearby players." },
        { 10915, "Flash Heal", "spell_holy_flashheal", "Antu'sul heals a friendly target for 480 to 567." },
        { 2860, "Chain Lightning", "spell_nature_chainlightning", "Antu'sul hurls a lightning bolt at the player, dealing 417 to 466 Nature damage and then jumping to additional nearby players. Each jump reduces the damage by 30%. Affects 3 total targets." },
        { 10413, "Earth Shock", "spell_nature_earthshock", "Antu'sul instantly shocks the target with concussive force, causing 380 to 402 Nature damage. It also interrupts spellcasting and prevents any spell in that school from being cast for 2 sec. Causes a high amount of threat." },
    },
    ["Theka the Martyr"] = {
        { 8600, "Fevered Plague", "spell_nature_nullifydisease", "Theka the Martyr inflicts 250 Nature damage to a player, then an additional 11 damage every 5 sec. for 3 min." },
    },
    ["Witch Doctor Zum'rah"] = {
        { 15245, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Witch Doctor Zum'rah hurls missiles of dark magic, inflicting Shadow damage to nearby players." },
        { 11086, "Ward of Zum'rah", "spell_totem_wardofdraining", "Witch Doctor Zum'rah casts a Ward of Zum'rah totem, which lasts 20 sec. and periodically summons a Skeleton of Zum'rah. Each Skeleton lasts 20 sec." },
        { 12491, "Healing Wave", "spell_nature_magicimmunity", "Witch Doctor Zum'rah calls upon Nature magic to heal an ally." },
        { 12739, "Shadow Bolt", "spell_shadow_shadowbolt", "Witch Doctor Zum'rah hurls a bolt of dark magic at a player, inflicting Shadow damage." },
    },
    ["Nekrum Gutchewer"] = {
        { 8600, "Fevered Plague", "spell_nature_nullifydisease", "Nekrum Gutchewer inflicts 250 Nature damage to a player, then an additional 11 damage every 5 sec. for 3 min." },
        { 13704, "Psychic Scream", "spell_shadow_psychicscream", "Nekrum Gutchewer lets out a psychic scream, causing up to 5 nearby players to flee for 6 sec." },
        { 8362, "Renew", "spell_holy_renew", "Nekrum Gutchewer heals an ally for 5 damage every 3 sec. for 20 sec." },
        { 15537, "Shadow Bolt", "spell_shadow_shadowbolt", "Nekrum Gutchewer hurls a bolt of dark magic at a player, inflicting Shadow damage." },
        { 12039, "Heal", "spell_holy_heal", "Nekrum Gutchewer calls upon Holy magic to heal an ally." },
    },
    ["Shadowpriest Sezz'ziz"] = {
        { 8600, "Fevered Plague", "spell_nature_nullifydisease", "Shadowpriest Sezz'ziz inflicts 250 Nature damage to a player, then an additional 11 damage every 5 sec. for 3 min." },
        { 13704, "Psychic Scream", "spell_shadow_psychicscream", "Shadowpriest Sezz'ziz lets out a psychic scream, causing up to 5 nearby players to flee for 6 sec." },
        { 8362, "Renew", "spell_holy_renew", "Shadowpriest Sezz'ziz heals an ally for 5 damage every 3 sec. for 20 sec." },
        { 15537, "Shadow Bolt", "spell_shadow_shadowbolt", "Shadowpriest Sezz'ziz hurls a bolt of dark magic at a player, inflicting Shadow damage." },
        { 12039, "Heal", "spell_holy_heal", "Shadowpriest Sezz'ziz calls upon Holy magic to heal an ally." },
    },
    ["Chief Ukorz Sandscalp"] = {
        { 0, "Chief Ukorz Sandscalp", nil, nil, 0, 7267 },
        { 11837, "Wide Slash", "ability_warrior_cleave", "Chief Ukorz Sandscalp inflicts normal damage plus 3 to players in a cone in front of him.", 1 },
        { 15496, "Cleave", "ability_warrior_cleave", "Chief Ukorz Sandscalp inflicts weapon damage plus 10 to a player and their nearest ally.", 1 },
        { 0, "Ruuzlu", nil, nil, 0, 7797 },
        { 7366, "Berserker Stance", "ability_racial_avatar", "Ruuzlu assumes an aggressive stance that generates rage when the warrior strikes an opponent. Lasts 4 min.", 1 },
    },
}

-- Rares and optional encounters
A.ShadowfangKeep = A.ShadowfangKeep or {}
A.ShadowfangKeep["Fel Steeds / Shadow Charger"] = {
    { 0, "Fel Steed", nil, nil, 0, 3864 },
    { 7139, "Fel Stomp", "ability_warstomp", "Fel Steed inflicts normal damage plus 20 to nearby players, stunning them for 3 sec. and increasing the Physical damage they take by 10.", 1 },
    { 0, "Shadow Charger", nil, nil, 0, 3865 },
}
A.ShadowfangKeep = A.ShadowfangKeep or {}
A.ShadowfangKeep["Deathsworn Captain (Rare)"] = {
    { 15496, "Cleave", "ability_warrior_cleave", "Deathsworn Captain inflicts weapon damage plus 10 to a player and their nearest ally." },
    { 9080, "Hamstring", "ability_shockwave", "Deathsworn Captain inflicts weapon damage plus 1 to a player, reducing its movement speed by 60% for 10 sec." },
}
A.RazorfenKraul = A.RazorfenKraul or {}
A.RazorfenKraul["Blind Hunter (Rare)"] = {
    { 8281, "Sonic Burst", "spell_shadow_teleport", "Blind Hunter inflicts normal damage plus 3 on nearby players, preventing them from spellcasting for 10 sec." },
    { 3242, "Ravage", "ability_ghoulfrenzy", "Blind Hunter inflicts normal damage plus 3 to a player, stunning them for 2 sec." },
}
A.RazorfenKraul = A.RazorfenKraul or {}
A.RazorfenKraul["Earthcaller Halmgar (Rare)"] = {
    { 9532, "Lightning Bolt", "spell_nature_lightning", "Earthcaller Halmgar blasts a player with lightning, inflicting Nature damage." },
    { 2484, "Earthbind Totem", "spell_nature_strengthofearthtotem02", "Earthcaller Halmgar summons an Earthbind Totem with 5 health at the feet of himself for 45 sec that slows the movement speed of players within 10 yards." },
    { 8270, "Summon Earth Rumbler", "spell_nature_earthquake", "Earthcaller Halmgar summons 1 Stone Rumbler to accompany himself until dismissed." },
}
A.Gnomeregan = A.Gnomeregan or {}
A.Gnomeregan["Dark Iron Ambassador (Rare)"] = {
    { 10870, "Summon Burning Servant", "spell_fire_fire", "Dark Iron Ambassador summons 1 Burning Servant to aid him in battle for 4 min." },
    { 9053, "Fireball", "spell_fire_flamebolt", "Dark Iron Ambassador inflicts Fire damage to a player." },
    { 184, "Fire Shield II", "spell_fire_immolation", "Dark Iron Ambassador surrounds an ally with a shield of flame that inflicts 19 Fire damage to nearby players every 3 sec. Lasts 1 min." },
}
A.ScarletMonastery = A.ScarletMonastery or {}
A.ScarletMonastery["Azshir the Sleepless (Rare)"] = {
    { 5137, "Call of the Grave", "spell_shadow_chilltouch", "Azshir the Sleepless inflicts 10 Shadow damage to a player after 60 sec." },
    { 7399, "Terrify", "ability_physical_taunt", "Terrifies a player, causing them to flee in fear for 4 sec. Only 1 target can be terrified at a time." },
    { 9373, "Soul Siphon", "spell_shadow_lifedrain02", "Azshir the Sleepless drains 2 health every 2 sec. from a player and their nearest ally, healing himself for up to twice the amount of health stolen. Lasts 12 sec." },
}
A.ScarletMonastery = A.ScarletMonastery or {}
A.ScarletMonastery["Fallen Champion (Rare)"] = {
    { 15496, "Cleave", "ability_warrior_cleave", "Fallen Champion inflicts weapon damage plus 10 to a player and their nearest ally." },
    { 7366, "Berserker Stance", "ability_racial_avatar", "Fallen Champion assumes an aggressive stance that generates rage when the warrior strikes an opponent. Lasts 4 min." },
}
A.ScarletMonastery = A.ScarletMonastery or {}
A.ScarletMonastery["Ironspine (Rare)"] = {
    { 21007, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Ironspine reduces the Physical damage dealt by nearby players by 1 for 2 min. Only one curse per warlock can be active on any one target." },
    { 3815, "Poison Cloud", "spell_nature_regenerate", "Ironspine inflicts 50 Nature damage to nearby players every 5 sec. for 45 sec." },
}
A.ZulFarrak = A.ZulFarrak or {}
A.ZulFarrak["Sergeant Bly"] = {
    { 11972, "Shield Bash", "ability_warrior_shieldbash", "Sergeant Bly bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec." },
    { 12170, "Revenge", "ability_warrior_revenge", "Sergeant Bly instantly counterattack a player for 16 to 20 damage. Revenge must follow a block, dodge, or parry." },
}
A.ZulFarrak = A.ZulFarrak or {}
A.ZulFarrak["Zerillis (Rare)"] = {
    { 6533, "Net", "ability_ensnare", "Zerillis immobilizes a player for 10 sec." },
    { 12551, "Frost Shot", "spell_ice_magicdamage", "Zerillis shoots at a player, inflicting 0 additional Frost damage and slowing its movement by 60% for 10 sec." },
}
A.Maraudon = A.Maraudon or {}
A.Maraudon["Meshlok the Harvester (Rare)"] = {
    { 11876, "War Stomp", "ability_bullrush", "Meshlok the Harvester inflicts normal damage plus 23 to nearby players, knocking them back and stunning them for 5 sec." },
    { 15501, "Earth Shock", "spell_nature_earthshock", "Meshlok the Harvester shocks a player with concussive force, inflicting Nature damage and interrupting the spell being cast for 2 sec." },
    { 13446, "Strike", "ability_rogue_ambush", "Meshlok the Harvester strikes at a player, inflicting increased melee damage." },
}
A.SunkenTemple = A.SunkenTemple or {}
A.SunkenTemple["Atal'ai Defenders"] = {
    { 0, "Gasher", nil, nil, 0, 5713 },
    { 118, "Polymorph", "spell_nature_polymorph", "Gasher transforms the player into a sheep, forcing them to wander around for up to 20 sec. While wandering, the sheep cannot attack or cast spells but will regenerate very quickly. Any damage will transform the target back into its normal form. Only one target can be polymorphed at a time. Only works on Beasts, Humanoids and Critters.", 1 },
    { 0, "Loro", nil, nil, 0, 5714 },
    { 12782, "Shield Spike", "inv_ammo_arrow_01", nil, 1 },
    { 0, "Hukku", nil, nil, 0, 5715 },
    { 12279, "Curse of Blood", "spell_shadow_ritualofsacrifice", "Hukku increases the Physical damage taken by a player by 1 for 10 min.", 1 },
    { 0, "Zolo", nil, nil, 0, 5712 },
    { 2860, "Chain Lightning", "spell_nature_chainlightning", "Zolo hurls a lightning bolt at the player, dealing 417 to 466 Nature damage and then jumping to additional nearby players. Each jump reduces the damage by 30%. Affects 3 total targets.", 1 },
    { 12506, "Atal'ai Skeleton Totem", "spell_shadow_raisedead", "Zolo casts an Atal'ai Totem, which lasts 1 min. and periodically summons an Atal'ai Skeleton. Each Skeleton lasts 30 sec.", 1 },
    { 0, "Mijan", nil, nil, 0, 5717 },
    { 11899, "Healing Ward", "spell_holy_layonhands", "Mijan summons a ward that lasts 30 sec. and periodically heals allies in an area around it.", 1 },
    { 12492, "Healing Wave", "spell_nature_magicimmunity", "Mijan calls upon Nature magic to heal an ally.", 1 },
    { 8362, "Renew", "spell_holy_renew", "Mijan heals an ally for 5 damage every 3 sec. for 20 sec.", 1 },
    { 8148, "Thorns Aura", "spell_nature_thorns", "Mijan causes 20 Nature damage to any creature that strikes a nearby party member. Players may only have one aura on them per paladin at any one time. The aura lasts 1 min.", 1 },
    { 0, "Zul'Lor", nil, nil, 0, 5716 },
    { 5532, "Cleave", "ability_warrior_cleave", "Zul'Lor inflicts normal damage plus 10 to a player and their nearest ally.", 1 },
    { 12530, "Frailty", "spell_shadow_animatedead", "Zul'Lor reduces all attributes of nearby players by 10 for 1 min.", 1 },
}
A.BlackrockDepths = A.BlackrockDepths or {}
A.BlackrockDepths["Panzor the Invincible (Rare)"] = {
    { 9941, "Spell Reflection", "spell_shadow_teleport", nil },
}
A.DireMaulEast = A.DireMaulEast or {}
A.DireMaulEast["Isalien"] = {
    { 27639, "Call Pet", "temp", nil },
    { 14443, "Multi-Shot", "ability_upgrademoonglaive", "Isalien fires a volley of missiles at a player and its nearby allies, striking up to 3 targets for normal damage plus 50." },
    { 12024, "Net", "ability_ensnare", "Isalien immobilizes a player for 5 sec." },
    { 27637, "Regrowth", "spell_nature_resistnature", "Isalien heals an ally for a fixed amount, then heals additional damage every 3 sec. for 21 sec." },
    { 27636, "Starshards", "spell_arcane_starfire", "Rains starshards down on the player target's head, causing 3000 Arcane damage over 6 sec." },
    { 25164, "Vengeance", "spell_shadow_unholyfrenzy", nil },
}
A.DireMaulWest = A.DireMaulWest or {}
A.DireMaulWest["Tzu'see (Rare)"] = {
    { 12540, "Gouge", "ability_gouge", "Tzu'see inflicts 20 damage to a player and stuns them for up to 4 sec. They will automatically stop attacking. Target must be facing them. Any damage received by the stunned target will revive it." },
    { 21060, "Blind", "spell_shadow_mindsteal", "Tzu'see blinds the target, causing them to wander confused for up to 10 sec. Any damage caused will remove the effect." },
    { 15667, "Sinister Strike", "spell_shadow_ritualofsacrifice", "Tzu'see inflicts normal damage plus 2 to a player." },
    { 15657, "Backstab", "ability_backstab", "Tzu'see inflicts normal damage plus 20 to a player, but only if attacking from behind." },
}
A.DireMaulWest = A.DireMaulWest or {}
A.DireMaulWest["Lord Hel'nurath"] = {
    { 20812, "Cripple", "spell_shadow_cripple", "Increased the time between a player's attacks by 100% and its movement by 50%, in addition to reducing its Strength by 50%. Lasts 15 sec." },
    { 22665, "Shadow Bolt Volley", "spell_shadow_shadowbolt", "Lord Hel'nurath hurls missiles of dark magic, inflicting Shadow damage to nearby players." },
}
A.Scholomance = A.Scholomance or {}
A.Scholomance["Blood Steward of Kirtonos"] = {
    { 3609, "Paralyzing Poison", "ability_poisonsting", "Blood Steward of Kirtonos stuns a player, rendering it unable to move or attack for 8 sec." },
    { 22371, "Curse of Impotence", "spell_nature_drowsy", "Decreases the Magical damage dealt by the target by 1 for 2 min." },
    { 11708, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Physical damage caused by the target is reduced by 37 for 2 min. Only one Curse per Warlock can be active on any one target." },
}
A.Scholomance = A.Scholomance or {}
A.Scholomance["Kormok"] = {
    { 27695, "Summon Bone Mages", "spell_shadow_raisedead", nil },
    { 27687, "Summon Bone Minions", "spell_shadow_raisedead", nil },
    { 27688, "Bone Shield", "spell_shadow_callofbone", nil },
    { 8269, "Enrage", "spell_shadow_unholyfrenzy", "Kormok increases his attack speed by 60% and the Physical damage it deals by 50 for 2 min." },
}
A.LowerBlackrockSpire = A.LowerBlackrockSpire or {}
A.LowerBlackrockSpire["Mor Grayhoof"] = {
    { 27546, "Faerie Dragon Form", "spell_nature_forceofnature", nil },
    { 27543, "Bear Form", "ability_racial_bearform", "Shapeshifts into a bear for 10 sec., increasing armor and hit points, as well as allowing the use of various bear abilities." },
    { 27545, "Cat Form", "ability_racial_bearform", nil },
    { 27554, "Swipe", "inv_misc_monsterclaw_03", nil },
    { 27555, "Shred", "ability_druid_disembowel", nil },
    { 27557, "Ferocious Bite", "ability_druid_ferociousbite", nil },
    { 27530, "Hurricane", "spell_nature_cyclone", "Mor Grayhoof creates a violent storm in the target area causing 500 Nature damage to players every 1 sec, and increasing the time between the attacks of players by 67%. Lasts 10 sec. Druid must channel to maintain the spell." },
}
A.UpperBlackrockSpire = A.UpperBlackrockSpire or {}
A.UpperBlackrockSpire["Jed Runewatcher (Rare)"] = {
    { 15749, "Shield Charge", "ability_warrior_charge", "Jed Runewatcher charges a player, knocking them back and inflicting normal damage plus 150." },
    { 11972, "Shield Bash", "ability_warrior_shieldbash", "Jed Runewatcher bashes a player with his shield, inflicting Physical damage and interrupting the spell being cast for 8 sec." },
    { 14516, "Strike", "ability_rogue_ambush", "Jed Runewatcher strikes at a player, inflicting increased melee damage." },
}
A.StratholmeServiceEntrance = A.StratholmeServiceEntrance or {}
A.StratholmeServiceEntrance["Stonespine (Rare)"] = {
    { 14331, "Vicious Rend", "ability_gouge", "Stonespine inflicts Physical damage to a player every 3 sec. for 15 sec." },
}
A.StratholmeMainGate = A.StratholmeMainGate or {}
A.StratholmeMainGate["Ezra Grimm"] = {
    { 7964, "Smoke Bomb", "ability_hibernation", "Ezra Grimm casts a smoke bomb, stunning nearby players for 4 sec." },
    { 17294, "Flame Breath", "spell_fire_fire", "Ezra Grimm inflicts 20 Fire damage to players in a cone in front of him." },
}
A.StratholmeMainGate = A.StratholmeMainGate or {}
A.StratholmeMainGate["The Unforgiven"] = {
    { 14907, "Frost Nova", "spell_frost_frostnova", "The Unforgiven inflicts Frost damage to nearby players, immobilizing them for up to 8 sec." },
}
A.StratholmeMainGate = A.StratholmeMainGate or {}
A.StratholmeMainGate["Postmaster Malown"] = {
    { 12741, "Curse of Weakness", "spell_shadow_curseofmannoroth", "Postmaster Malown reduces the Physical damage dealt by nearby players by 1 for 2 min. Only one curse per warlock can be active on any one target." },
    { 6253, "Backhand", "inv_gauntlets_05", "Backhands a player, stunning them for 2 sec." },
    { 12542, "Fear", "spell_shadow_possession", "Postmaster Malown strikes fear in a player, causing them to flee in terror for 4 sec. Only 1 target can be feared at a time." },
    { 13338, "Curse of Tongues", "spell_shadow_curseoftounges", "Postmaster Malown forces a player to speak in Demonic, reducing its casting speed by 50% for 15 sec. Only one curse per warlock can be active on any one target." },
    { 7713, "Wailing Dead", "spell_shadow_possession", "Postmaster Malown reduces all the attributes of nearby players by 1% for 6 sec." },
}
A.StratholmeMainGate = A.StratholmeMainGate or {}
A.StratholmeMainGate["Skul (Rare)"] = {
    { 15230, "Arcane Bolt", "spell_arcane_starfire", "Skul hurls a magical bolt at a player, inflicting Arcane damage." },
    { 15499, "Frost Shock", "spell_frost_frostshock", "Skul inflicts Frost damage to a player and reduces its movement speed for 8 sec." },
    { 16799, "Frostbolt", "spell_frost_frostbolt02", "Skul inflicts Frost damage to a player and reduces its movement speed for 4 sec." },
}

-- Added from Wowhead's WoW: Forever NPC data (November 2026). Names, icons and
-- descriptions not given here are filled from the game client.
local function add(key, boss, rows)
    A[key] = A[key] or {}
    A[key][boss] = rows
end
add("RuinsofLordaeron", "Lordaeron Captain", { { 5532, "Cleave" }, { 7165, "Battle Stance" }, { 9080, "Hamstring" }, { 1266050, "Apparition" } })
add("BlackfathomDeeps", "Lorgus Jett", { { 12167, "Lightning Bolt" }, { 12550, "Lightning Shield" } })
add("BlackfathomDeeps", "Baron Aquanis", { { 15043, "Frostbolt" }, { 15531, "Frost Nova" } })
add("BlackfathomDeeps", "Old Serra'kis", { { 8433, "Leech Pulse" } })
add("ExcavationSite", "Highland Horror", { { 9616, "Wild Regeneration" }, { 1316480, "Entangling Roots" }, { 1309071, "Intense Heat" } })
add("BlackrockDepths", "Ribbly Screwspigot", { { 12540, "Gouge" }, { 9080, "Hamstring" }, { 12907, "Gnomish Mind Control Cap" } })
add("AlcazPrison", "Blazeroar", { { 1275847, "Reveal Form" }, { 1271604, "Searing Scales" }, { 9573, "Flame Breath" }, { 18399, "Flamestrike" },
    { 12466, "Fireball" }, { 1271593, "Fear" }, { 3391, "Thrash" }, { 15716, "Enrage" } })
add("TheDrownedCity", "Deathless Marrow", { { 1283027, "Poisoned Blood" }, { 1283034, "Bloodbolt" }, { 1283081, "Shield Slam" }, { 1283083, "Shield Spike" },
    { 1283086, "Fireball" }, { 1283087, "Curse of Blood" }, { 1283073, "Charge" }, { 1283076, "Strike" } })
add("TheDrownedCity", "Captain Dreadrise", { { 1282842, "Embrine" }, { 1282860, "Waterbolt Volley" } })
add("TheDrownedCity", "Primeval Elemental", { { 1290978, "Waterbolt" }, { 1290980, "Freeze Water" } })
add("TheDrownedCity", "Min'loth the Serpent", { { 1283250, "Drench" }, { 1283266, "Drain Blood" }, { 1283233, "Deluge" }, { 1313471, "Fear" },
    { 1283295, "Transform" }, { 1283313, "Poison Bolt Volley" }, { 1283327, "Fatal Bite" } })
add("TheDrownedCity", "Umbra (Rare)", { { 1283423, "Rend" } })
add("TheDrownedCity", "Gill (Rare)", { { 1291692, "Throw Dynamite" } })
add("TheDrownedCity", "\"Pyromancer\" Braxton (Rare)", { { 1291712, "Head Smash" } })
add("BlackmawHold", "Gortek the Apprentice (Rare)", { { 9532, "Lightning Bolt" }, { 13281, "Earth Shock" } })
add("BlackmawHold", "Mopes (Rare)", { { 9613, "Shadow Bolt" }, { 14868, "Curse of Agony" } })
add("BlackmawHold", "Tunnelweb Matriarch (Rare)", { { 744, "Poison" }, { 745, "Web" } })
add("AlcazPrison", "Tidemistress Ca'zass", { { 8398, "Frostbolt Volley" }, { 15532, "Frost Nova" }, { 1271375, "Blizzard" } })
add("AlcazPrison", "Overseer Wrex", { { 16856, "Mortal Strike" }, { 9128, "Battle Shout" } })
add("AlcazPrison", "Katerina the Cleaner", { { 1271761, "Grievous Garrote" }, { 3583, "Deadly Poison" } })
add("AlcazPrison", "The Questioner", { { 17620, "Drain Life" }, { 12054, "Rend" } })
add("ShapersTerrace", "Titanosaur", { { 1294312, "Mighty Blow" }, { 1294313, "Terrifying Roar" } })
add("ShapersTerrace", "Venomridge", { { 1310365, "Poison Bolt Volley" }, { 3604, "Tendon Rip" } })
add("ShapersTerrace", "Thunderhoof", { { 1310513, "Chain Lightning" }, { 8078, "Thunderclap" }, { 1301404, "Lightning Cloud" } })
add("ShapersTerrace", "Direhorn Matriarch", { { 1287876, "Trihorn Charge" }, { 1287886, "Puncture" }, { 1287872, "Tail Lash" } })
add("ShapersTerrace", "Izha'Rel and Tor'Rel", { { 15089, "Frost Shock" }, { 1287756, "Fiery Talons" }, { 1287747, "Berserk" } })
add("ShapersTerrace", "Vitrix", { { 1312869, "Leech Poison" }, { 1312870, "Poison Shock" } })
add("LowerBlackrockSpire", "Crystal Fang (Rare)", { { 16416, "Summon Spire Spiderling" } })
add("KroldokStronghold", "Slavecrusher Grox", { { 1280085, "Force Compliance" }, { 11428, "Knockdown" }, { 21049, "Bloodlust" } })
add("KroldokStronghold", "Twilight Commander Zarmok", { { 1280011, "Rending Whirl" }, { 12057, "Strike" }, { 8599, "Enrage" } })
add("KroldokStronghold", "War Handler Ashka", { { 1282076, "Command: Kill!" }, { 9128, "Battle Shout" }, { 12057, "Strike" } })
add("KroldokStronghold", "Nar'gurk", { { 1280259, "Convert" }, { 1293696, "Demonic Brand" }, { 1280356, "Shadow Bolt Volley" }, { 1280353, "Consecration" } })
add("KroldokStronghold", "Bossman Toof", { { 16856, "Mortal Strike" }, { 15548, "Thunderclap" }, { 16244, "Demoralizing Shout" } })
add("KroldokStronghold", "Overlord Mugg", { { 1282387, "Mugg's Fury" }, { 1282397, "Crushing Slam" }, { 1282393, "Set of Maces" }, { 1282394, "Set of Mauls" } })

-- Scarlet Monastery is listed as four wings; each wing reads the shared boss data.
for _, wing in ipairs({ "Graveyard", "Library", "Armory", "Cathedral" }) do
    A["ScarletMonastery" .. wing] = A.ScarletMonastery
end
