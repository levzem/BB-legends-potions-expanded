::LegendsPotionsExpanded.Potions <- {
	Definitions = [
		// Orcs
		{
			Key = "orc_mad_berserker",
			Name = "Sweetness of Pain",
			Description = "You embrace the suck. Pain no longer brings fear.",
			Tooltip = "HP loss does not trigger morale checks.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_orc_mad_berserker_potion_effect",
			PotionFlag = "PotionsExpandedOrcMadBerserker",
			EnemyTypes = [::Const.EntityType.LegendOrcMadBerserker],
			IsLegendary = false,
			ResearchBook = "greenskins",
			CreatureName = "Orc Mad Berserker"
		},
		{
			Key = "orc_tyrant",
			Name = "Voice of Dominion",
			Description = "Your voice carries the unquestioning authority of a tyrant.",
			Tooltip = "Rally the Troops gains [color=%positive%]+15[/color] to its bonus, costs [color=%positive%]1[/color] less AP and [color=%positive%]40%[/color] less Fatigue.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_orc_tyrant_potion_effect",
			PotionFlag = "PotionsExpandedOrcTyrant",
			EnemyTypes = [::Const.EntityType.LegendOrcTyrant],
			IsLegendary = false,
			ResearchBook = "greenskins",
			CreatureName = "Orc Tyrant"
		},

		// Goblins
		{
			Key = "goblin_elite",
			Name = "Spiteful Serum",
			Description = "The sight of an enemy's wounds lends fresh energy to your spite.",
			Tooltip = "The first HP-damaging hit against an injured enemy each turn restores [color=%positive%]5[/color] Fatigue.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_goblin_elite_potion_effect",
			PotionFlag = "PotionsExpandedGoblinElite",
			EnemyTypes = [::Const.EntityType.LegendGoblinHarrier, ::Const.EntityType.LegendGoblinFiend, ::Const.EntityType.LegendGoblinTribeDefender],
			IsLegendary = false,
			ResearchBook = "greenskins",
			CreatureName = "Goblin Elite"
		},
		{
			Key = "goblin_rider",
			Name = "Running Fang Draught",
			Description = "The scent of fear brings out the predator in you.",
			Tooltip = "Deal [color=%positive%]+7.5%[/color] melee damage per negative morale level of the target.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_goblin_rider_potion_effect",
			PotionFlag = "PotionsExpandedGoblinRider",
			EnemyTypes = [::Const.EntityType.LegendGoblinDirewolfRider, ::Const.EntityType.LegendGoblinWhiteDirewolfRider],
			IsLegendary = false,
			ResearchBook = "greenskins",
			CreatureName = "Goblin Direwolf Rider"
		},
		{
			Key = "goblin_witchdoctor",
			Name = "Dr. Snogg's Jungle Juice",
			Description = "Guaranteed to repel all jungle insects, or your money back.",
			Tooltip = "Immune to Insect Swarm.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_goblin_witchdoctor_potion_effect",
			PotionFlag = "PotionsExpandedGoblinWitchdoctor",
			EnemyTypes = [::Const.EntityType.LegendGoblinWitchDoctor],
			IsLegendary = false,
			ResearchBook = "greenskins",
			CreatureName = "Goblin Witchdoctor"
		},

		// Ancient Undead
		{
			Key = "ancient_gladiator",
			Name = "Retiarius' Draught",
			Description = "Forgotten arena instincts guide the cast of a net.",
			Tooltip = "Throwing nets costs [color=%positive%]1[/color] less AP and [color=%positive%]50%[/color] less Fatigue; minimum [color=%negative%]1[/color] AP.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_ancient_gladiator_potion_effect",
			PotionFlag = "PotionsExpandedAncientGladiator",
			EnemyTypes = [::Const.EntityType.SkeletonGladiator],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Ancient Gladiator"
		},
		{
			Key = "mummy_infantry",
			Name = "Mummy's Curse",
			Description = "The funerary rites of the embalmed are etched into your flesh. Their dying curse can no longer take hold.",
			Tooltip = "Immune to Curse of the Mummy.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_mummy_infantry_potion_effect",
			PotionFlag = "PotionsExpandedMummyInfantry",
			EnemyTypes = [::Const.EntityType.LegendMummyLight, ::Const.EntityType.LegendMummyMedium],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Embalmed Mummy"
		},
		{
			Key = "mummy_noble",
			Name = "Sepulchral Reach",
			Description = "The measured reach of a buried noble turns a distant blow into a stumbling retreat.",
			Tooltip = "Melee hits at two-tile range have a [color=%positive%]20%[/color] chance to inflict Staggered for [color=%positive%]1[/color] target turn, respecting Stagger immunity.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_mummy_noble_potion_effect",
			PotionFlag = "PotionsExpandedMummyNoble",
			EnemyTypes = [::Const.EntityType.LegendMummyHeavy],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Embalmed Noble"
		},
		{
			Key = "mummy_priest",
			Name = "Last Rites Tincture",
			Description = "An ancient funerary instinct gives your killing blows a terrible finality.",
			Tooltip = "Kills produce a valid fatality whenever the attack and target support it.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_mummy_priest_potion_effect",
			PotionFlag = "PotionsExpandedMummyPriest",
			EnemyTypes = [::Const.EntityType.LegendMummyPriest],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Embalmed Priest"
		},
		{
			Key = "mummy_queen",
			Name = "Draught of the Open Tomb",
			Description = "Each telling strike opens a fleeting path through the press of battle.",
			Tooltip = "Once per turn after a successful melee hit, your next one-tile movement ignores enemy zones of control.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_mummy_queen_potion_effect",
			PotionFlag = "PotionsExpandedMummyQueen",
			EnemyTypes = [::Const.EntityType.LegendMummyQueen],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Embalmed Queen"
		},

		// Undead
		{
			Key = "treasure_hunter",
			Name = "Ichor of Preservation",
			Description = "The preserving ichor of an ancient tomb makes your body a little harder to destroy.",
			Tooltip = "Take [color=%positive%]5%[/color] less damage.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_treasure_hunter_potion_effect",
			PotionFlag = "PotionsExpandedTreasureHunter",
			EnemyTypes = [::Const.EntityType.ZombieTreasureHunter],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Lost Treasure Hunter"
		},
		{
			Key = "banshee",
			Name = "Widow's Lament",
			Description = "Every wound you deliver carries an echo of the mourning dead.",
			Tooltip = "Every attack hit dealing HP damage causes a morale check with an additional [color=%negative%]-5[/color] modifier. One check per hit, including hits below the normal HP-damage threshold.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_banshee_potion_effect",
			PotionFlag = "PotionsExpandedBanshee",
			EnemyTypes = [::Const.EntityType.LegendBanshee],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Winselmutter"
		},
		{
			Key = "wicht",
			Name = "Graveward Tincture",
			Description = "A trace of the grave clings to your flesh, softening blows that pass through armor.",
			Tooltip = "Take [color=%positive%]20%[/color] less HP damage from attacks that completely ignore armor.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_wicht_potion_effect",
			PotionFlag = "PotionsExpandedWicht",
			EnemyTypes = [::Const.EntityType.LegendWicht],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Wicht"
		},

		// Cultists
		{
			Key = "fault_finder",
			Name = "Reclaimer's Ichor",
			Description = "Dead flesh breaks down beneath your feet, returning a little of its stolen vitality.",
			Tooltip = "At the start of your turn, consume a consumable corpse on your tile to recover [color=%positive%]5[/color] HP and [color=%positive%]5[/color] Fatigue.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_fault_finder_potion_effect",
			PotionFlag = "PotionsExpandedFaultFinder",
			EnemyTypes = [::Const.EntityType.FaultFinder],
			IsLegendary = false,
			ResearchBook = "undead",
			CreatureName = "Fault Finder"
		},

		// Animals
		{
			Key = "donkey",
			Name = "Packmule's Reserve",
			Description = "Your back and shoulders bear their burdens with a mule's stubborn ease.",
			Tooltip = "Bagged items impose no maximum-Fatigue penalty, including two-handed weapons.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_donkey_potion_effect",
			PotionFlag = "PotionsExpandedDonkey",
			EnemyTypes = [::Const.EntityType.CaravanDonkey],
			IsLegendary = false,
			ResearchBook = "beasts",
			CreatureName = "Donkey"
		},
		{
			Key = "horse",
			Name = "Courser's Cordial",
			Description = "A courser's tireless stride takes hold in the muscles of your legs.",
			Tooltip = "Movement costs [color=%positive%]25%[/color] less Fatigue.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_horse_potion_effect",
			PotionFlag = "PotionsExpandedHorse",
			EnemyTypes = [::Const.EntityType.LegendHorse],
			IsLegendary = false,
			ResearchBook = "beasts",
			CreatureName = "Horse"
		},
		{
			Key = "bear",
			Name = "Mauler's Brew",
			Description = "Your close blows carry the disorienting force of a bear's paw.",
			Tooltip = "Adjacent melee hits dealing HP damage have a [color=%positive%]25%[/color] chance to inflict Baffled for [color=%positive%]1[/color] turn.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_bear_potion_effect",
			PotionFlag = "PotionsExpandedBear",
			EnemyTypes = [::Const.EntityType.LegendBear],
			IsLegendary = false,
			ResearchBook = "beasts",
			CreatureName = "Bear"
		},
		{
			Key = "wardog",
			Name = "Hound's Persistence",
			Description = "The urge to pursue anything that turns its back is now quite difficult to resist.",
			Tooltip = "[color=%positive%]+10[/color] Melee Skill on attacks of opportunity.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_wardog_potion_effect",
			PotionFlag = "PotionsExpandedWardog",
			EnemyTypes = [::Const.EntityType.Wardog, ::Const.EntityType.Warhound],
			IsLegendary = false,
			ResearchBook = "beasts",
			CreatureName = "Wardog"
		},
		{
			Key = "sighthound",
			Name = "Harecatcher's Draught",
			Description = "Your eyes track the slightest hesitation in your quarry's movements.",
			Tooltip = "[color=%positive%]+10%[/color] melee damage against enemies with lower current Initiative.",
			EffectScript = "scripts/skills/effects/legends_potions_expanded_sighthound_potion_effect",
			PotionFlag = "PotionsExpandedSighthound",
			EnemyTypes = [::Const.EntityType.LegendSighthound],
			IsLegendary = false,
			ResearchBook = "beasts",
			CreatureName = "Sighthound"
		},
	],
	ByKey = {},

	function getItemScript(_potion)
	{
		return "scripts/items/misc/anatomist/legends_potions_expanded_" + _potion.Key + "_potion_item";
	}

	function createItem(_potion)
	{
		return ::new(this.getItemScript(_potion));
	}

	function isAcquired(_potion)
	{
		return ::World.Statistics.getFlags().get("is" + _potion.PotionFlag + "PotionAcquired");
	}

	function isDiscovered(_potion)
	{
		return ::World.Statistics.getFlags().get("is" + _potion.PotionFlag + "PotionDiscovered");
	}

	function shouldDrop(_potion)
	{
		return ::World.Statistics.getFlags().get("shouldDrop" + _potion.PotionFlag + "Potion");
	}

	function acquire(_potion)
	{
		return ::World.Statistics.getFlags().set("is" + _potion.PotionFlag + "PotionAcquired", true);
	}

	function release(_potion)
	{
		return ::World.Statistics.getFlags().set("is" + _potion.PotionFlag + "PotionAcquired", false);
	}

	function discover(_potion)
	{
		return ::World.Statistics.getFlags().set("is" + _potion.PotionFlag + "PotionDiscovered", true);
	}

	function drop(_potion)
	{
		return ::World.Statistics.getFlags().set("shouldDrop" + _potion.PotionFlag + "Potion", true);
	}

	function clearDrop(_potion)
	{
		return ::World.Statistics.getFlags().set("shouldDrop" + _potion.PotionFlag + "Potion", false);
	}

	function onActorKilled(_actor, _killer, _combatID)
	{
		if (::Tactical.State.getStrategicProperties().IsArenaMode)
		{
			return;
		}
		if (_actor.getFaction() == ::Const.Faction.Player || _actor.getFaction() == ::Const.Faction.PlayerAnimals)
		{
			return;
		}
		foreach (potion in this.Definitions)
		{
			if (potion.EnemyTypes.find(_actor.getType()) == null)
			{
				continue;
			}
			if (!potion.IsLegendary && _killer != null && _killer.getFaction() != ::Const.Faction.Player && _killer.getFaction() != ::Const.Faction.PlayerAnimals)
			{
				return;
			}
			this.drop(potion);
			return;
		}
	}

	function onBattleWon(_combatLoot)
	{
		if (::Tactical.State.getStrategicProperties().IsArenaMode)
		{
			return;
		}
		foreach (potion in this.Definitions)
		{
			if (!this.shouldDrop(potion) || this.isAcquired(potion))
			{
				continue;
			}
			// Don't mark as acquired if inventory is full
			local item = this.createItem(potion);
			if (_combatLoot.add(item) == null)
			{
				continue;
			}
			this.acquire(potion);
			this.discover(potion);
		}
	}

	function clearPendingDrops()
	{
		foreach (potion in this.Definitions)
		{
			this.clearDrop(potion);
		}
	}
};

foreach (potion in ::LegendsPotionsExpanded.Potions.Definitions)
{
	::LegendsPotionsExpanded.Potions.ByKey[potion.Key] <- potion;
}
