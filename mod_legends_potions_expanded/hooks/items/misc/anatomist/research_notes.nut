local bookOrders = {
	greenskins = [
		"Goblin", "Goblin Elite", "Goblin Direwolf Rider", "Goblin Overseer", "Goblin Shaman", "Goblin Witchdoctor",
		"Orc Young", "Orc Berserker", "Orc Mad Berserker", "Orc Warrior", "Orc Elite", "Orc Behemoth", "Orc Warlord", "Orc Tyrant"
	],
	undead = [
		"Ancient Skeleton", "Ancient Gladiator", "Ancient Honor Guard", "Ancient Priest",
		"Embalmed Mummy", "Embalmed Noble", "Embalmed Priest", "Embalmed Queen",
		"Necrosavant", "Necrosavant Lord", "Wiederganger", "Lost Treasure Hunter", "Fallen Hero", "Fallen Betrayer",
		"Geist", "Wicht", "Winselmutter", "Necromancer", "Fault Finder"
	],
	beasts = [
		"Donkey", "Horse", "Wardog", "Sighthound", "Demon Hound", "Direwolf", "White Direwolf", "Hyena", "Raging Hyena", "Bear",
		"Nachzehrer", "Skin Ghoul", "Webknecht", "Redback",
		"Serpent", "Basilisk Drone", "Basilisk Sentry", "Lindwurm", "Stollwurm",
		"Unhold", "Rock Unhold", "Schrat", "Greenwood Schrat", "Alp", "Demon Alp", "Hexe", "Hexe Leader", "Ifrit"
	],
	legendary = [
		"Kraken", "Ijirok", "Rachegeist", "Lorekeeper", "Conqueror", "Lesser Flesh Golem", "Greater Flesh Golem", "The Grand Diviner"
	]
};
local hookBook = function (_book, _creatureNames)
{
	local order = {};
	foreach (i, name in _creatureNames)
	{
		order[name] <- i;
	}
	::LegendsPotionsExpanded.Mod.hook("scripts/items/misc/anatomist/research_notes_" + _book + "_item", function (q)
	{
		q.getTooltip = @(__original) function ()
		{
			local ret = __original();
			if (!::LegendsPotionsExpanded.isEnabled(::World.Assets.getOrigin()))
			{
				return ret;
			}
			foreach (potion in ::LegendsPotionsExpanded.Potions.Definitions)
			{
				if (potion.ResearchBook != _book)
				{
					continue;
				}
				local discovered = ::LegendsPotionsExpanded.Potions.isDiscovered(potion);
				if (_book == "legendary" && !discovered)
				{
					continue;
				}
				ret.push({
					id = 200 + ret.len(), type = "text", icon = "ui/icons/special.png",
					text = potion.CreatureName + ": " + (discovered ? potion.Name : "???")
				});
			}
			// Reorder existing research rows only, preserving metadata and other mods' rows.
			local slots = [], entries = [];
			foreach (i, row in ret)
			{
				if (row.type != "text" || !("text" in row))
				{
					continue;
				}
				local separator = row.text.find(": ");
				if (separator == null)
				{
					continue;
				}
				local creature = row.text.slice(0, separator);
				if (!(creature in order))
				{
					continue;
				}
				slots.push(i);
				entries.push({ Rank = order[creature], Index = i, Row = row });
			}
			entries.sort(function (a, b)
			{
				return a.Rank == b.Rank ? a.Index - b.Index : a.Rank - b.Rank;
			});
			foreach (i, entry in entries)
			{
				ret[slots[i]] = entry.Row;
			}
			return ret;
		};
	});
};
foreach (book, creatureNames in bookOrders)
{
	hookBook(book, creatureNames);
}
