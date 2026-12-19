# Legends: Potions Expanded

Adds 19 Anatomist potions to Legends.

Works with Anatomists and any origin that enables Legends potions.

## Installation

Requires Legends 20.0.9+, Modern Hooks 0.7.0+, and the Of Flesh and Faith DLC.

Copy `mod_legends_potions_expanded-2.0.0.zip` into the game's `data` folder, replacing the older version.

## Potions

| Enemy | Potion | Permanent effect |
| --- | --- | --- |
| Orc Mad Berserker | Sweetness of Pain | HP loss does not trigger morale checks. |
| Orc Tyrant | Voice of Dominion | Rally gains +15 to its bonus, including charm/sleep removal, and costs 1 less AP and 40% less Fatigue. Does not grant Rally. |
| Goblin Elite | Spiteful Serum | The first HP-damaging hit against an injured enemy each turn restores 5 Fatigue. |
| Goblin Direwolf Rider | Running Fang Draught | +7.5% melee damage per negative morale level of the target: Wavering +7.5%, Breaking +15%, Fleeing +22.5%. |
| Goblin Witchdoctor | Dr. Snogg's Jungle Juice | Immune to Insect Swarm. |
| Ancient Gladiator | Retiarius' Draught | Throwing nets costs 1 less AP and 50% less Fatigue; minimum 1 AP. |
| Embalmed Mummy | Mummy's Curse | Immune to Curse of the Mummy. |
| Embalmed Noble | Sepulchral Reach | Melee hits at two-tile range have a 20% chance to inflict Staggered for 1 turn. |
| Embalmed Priest | Last Rites Tincture | Kills cause a fatality when the attack and target allow it. |
| Embalmed Queen | Draught of the Open Tomb | After a successful melee hit on your turn, your next one-tile movement ignores enemy zones of control. Normal AP and Fatigue costs; once per turn, expires at turn end. |
| Lost Treasure Hunter | Ichor of Preservation | Take 5% less damage. |
| Winselmutter | Widow's Lament | Every HP-damaging hit causes a morale check with an extra -5 modifier. One check per hit, including with Fearsome. |
| Wicht | Graveward Tincture | Take 20% less HP damage from attacks that completely ignore armor. |
| Fault Finder | Reclaimer's Ichor | Consume an eligible corpse on your tile at turn start to recover 5 HP and 5 Fatigue. |
| Donkey | Packmule's Reserve | Bagged items impose no maximum-Fatigue penalty, including two-handed weapons. |
| Horse | Courser's Cordial | Movement costs 25% less Fatigue. |
| Bear | Mauler's Brew | Adjacent melee hits dealing HP damage have a 25% chance to inflict Baffled for 1 turn: -15% damage, maximum Fatigue and Initiative. |
| Wardog | Hound's Persistence | +10 Melee Skill on attacks of opportunity. |
| Sighthound | Harecatcher's Draught | +10% melee damage against enemies with lower current Initiative. |

## Development

Set `BB_DATA_DIR` in this mod's `.env` and run `just install` from the mod folder.

For artwork, run `just art-setup` once. See the [art guide](art/potions/README.txt)
for layers and settings.

Expanded potions are automatically added for all origins that enable Legends potion drops by providing a nonempty `m.LegendAnatomistPotions` array.
