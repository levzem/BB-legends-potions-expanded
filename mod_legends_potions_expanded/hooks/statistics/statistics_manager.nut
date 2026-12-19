local renamed = {
	PotionsExpandedBasiliskDrone = "BasiliskDrone",
	PotionsExpandedBasiliskSentry = "BasiliskSentry",
	NecrosavantLore = "NecrosavantLord",
	Skinghoul = "SkinGhoul"
};

::LegendsPotionsExpanded.Mod.hook("scripts/statistics/statistics_manager", function (q)
{
	q.onDeserialize = @(__original) function (_in)
	{
		local result = __original(_in);
		local flags = this.getFlags();
		foreach (oldName, name in renamed)
		{
			foreach (suffix in ["PotionAcquired", "PotionDiscovered"])
			{
				local oldFlag = "is" + oldName + suffix;
				if (flags.get(oldFlag))
				{
					flags.set("is" + name + suffix, true);
					flags.remove(oldFlag);
				}
			}
		}
		return result;
	};
});
