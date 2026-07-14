function ChangeAdventureXp(_amount)
{
	global.adventureXP += _amount
	if global.adventureXP >= global.adventureXPMax
	{
		var _xpDiff = global.adventureXP - global.adventureXPMax
		global.adventureXP = _xpDiff;
		global.adventureRank ++;
	}
}

function CreateArtefact(_rarity,_set,_type)
{
	var _artifact = {
		name: "",
		rarity: _rarity,
		mainStat: [-1,-1], //[name stat, value]
		substat:
		{
			hp:0,
			atk:0,
			def:0,
			hpPercent:0,
			atkPercent:0,
			defPercent:0,
			em:0,
			er:0,
			critRate:0,
			critDmg:0,
		}
	}
	
	return _artifact;
}