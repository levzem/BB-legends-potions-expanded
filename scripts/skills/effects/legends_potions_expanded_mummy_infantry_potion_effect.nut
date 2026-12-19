this.legends_potions_expanded_mummy_infantry_potion_effect <- this.inherit("scripts/skills/effects/anatomist_potion_effect", {
	m = { Potion = ::LegendsPotionsExpanded.Potions.ByKey.mummy_infantry },

	function create()
	{
		this.anatomist_potion_effect.create();
		this.m.ID = "effects.legends_potions_expanded_mummy_infantry_potion";
		this.m.Name = "Mummy's Curse";
		this.m.Description = this.m.Potion.Description;
		this.m.Icon = "skills/legends_potions_expanded_mummy_infantry_potion.png";
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1)
	{
		return this.m.Potion.Tooltip;
	}

	function onAdded()
	{
		this.getContainer().removeByID("effects.legend_curse_of_the_mummy");
	}
});
