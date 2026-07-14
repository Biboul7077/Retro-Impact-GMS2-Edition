function PurchaseItem(_item, _cost, _amount)
{
	if global.playerMoney >= _cost
	{
		global.playerHasAnyItems = true;
		global.playerItemUnlocked[_item] = true;
		global.playerAmmo[_item] += _amount;
		global.playerMoney -= _cost;
		global.playerEquipped = _item;
		instance_destroy(activate);
		
		var _desc = "";
		switch (_item)
		{
			default: _desc = "DESC_NoDesc"; break;
		}
		with oTextbox TextSetup(_desc, CHARACTER.NPC);
	}
	else
	{
		with oTextbox TextSetup("SHOP_NotEnough", CHARACTER.NPC);
	}
}