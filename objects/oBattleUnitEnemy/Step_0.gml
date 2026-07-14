event_inherited();

if hp <= 0
{
	if !looted
	{
		looted = true;
		if random(1) <= item[1] global.playerInventory[INVENTORY.CHARACTERS][0][item[0]].amount ++;
		global.playerMoney += irandom_range(moraValue[0],moraValue[1]);
		global.party[0].xp += xpValue;
		if global.party[0].xp >= EXP_CHARACTER[global.party[0].lv]
		{
			var _xpDiff = global.party[0].xp - EXP_CHARACTER[global.party[0].lv]
			global.party[0].xp = _xpDiff;
			global.party[0].lv ++;
			CalcStatsParty(global.party[0]);
		}
	}
	image_blend = c_red;
	image_alpha -= 0.01;
}
