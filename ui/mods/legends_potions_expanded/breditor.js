(function ()
{
	if (typeof WorldBreditorScreen === "undefined")
	{
		return;
	}

	var original = WorldBreditorScreen.prototype.notifyBackendNIReroll;
	WorldBreditorScreen.prototype.notifyBackendNIReroll = function (_request, _callback)
	{
		var self = this;
		return original.call(this, _request, function (_result)
		{
			_callback(_result);
			if (_result.ID.indexOf("misc.legends_potions_expanded_") === 0)
			{
				var label = _result.ID.slice("misc.legends_potions_expanded_".length).replace(/_/g, " ");
				self.mNamedItemsPanel.Rows[1][1].TypeButton.changeButtonText(label.charAt(0).toUpperCase() + label.slice(1));
			}
		});
	};
})();
