local screen = "scripts/ui/screens/world/world_breditor_screen";
if (::IO.enumerateFiles("scripts/ui/screens/world").find(screen) == null)
{
	return;
}

::Hooks.registerLateJS("ui/mods/legends_potions_expanded/breditor.js");

local potions = ::LegendsPotionsExpanded.Potions;

::LegendsPotionsExpanded.Mod.hook(screen, function (q)
{
	q.prepareNI = @(__original) function ()
	{
		local ret = __original();
		local alchemy = ret.Items.Alchemy.List;
		foreach (potion in potions.Definitions)
		{
			local script = potions.getItemScript(potion);
			if (alchemy.find(script) == null)
			{
				alchemy.push(script);
			}
		}
		return ret;
	};
});
