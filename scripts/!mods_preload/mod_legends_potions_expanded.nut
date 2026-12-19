::LegendsPotionsExpanded <- {
	ID = "mod_legends_potions_expanded",
	Name = "Legends: Potions Expanded",
	Version = "2.0.0",

	function isEnabled(_origin)
	{
		if ("State" in ::Tactical && ::Tactical.State != null && ::Tactical.State.isScenarioMode())
		{
			return false;
		}
		if (_origin == null || !("m" in _origin) || _origin.m == null || !("LegendAnatomistPotions" in _origin.m))
		{
			return false;
		}
		local recipes = _origin.m.LegendAnatomistPotions;
		return typeof recipes == "array" && recipes.len() > 0;
	}
};

::LegendsPotionsExpanded.Mod <- ::Hooks.register(::LegendsPotionsExpanded.ID, ::LegendsPotionsExpanded.Version, ::LegendsPotionsExpanded.Name);
::LegendsPotionsExpanded.Mod.require("mod_legends >= 20.0.9", "mod_modern_hooks >= 0.7.0", "dlc_paladins");
::LegendsPotionsExpanded.Mod.queue(">mod_legends", function ()
{
	::include("mod_legends_potions_expanded/load.nut");
	::logInfo(::LegendsPotionsExpanded.Name + " " + ::LegendsPotionsExpanded.Version + " loaded.");
});
