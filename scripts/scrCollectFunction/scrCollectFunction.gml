function CollectCoins(_array)
{
	global.playerMoney = min(global.playerMoney + _array[0], _array[1]);
}

function CollectItem(_array)
{
	global.playerInventory[INVENTORY.MATERIAL][0][_array[0]].amount ++;
}

function CollectWeapon(_weapon)
{
	
}

function CollectArtefact(_artefact)
{
	
}