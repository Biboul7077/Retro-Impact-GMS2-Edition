global.arrayReaction = [
	[-1,-1,-1,-1,-1,-1,-1,-1],
	[-1,-1,Vaporize,Overloaded,Melt,Burning,Swirl,Cristallize],
	[-1,Vaporize,-1,ElectroCharged,Frozen,Bloom,Swirl,Cristallize],
	[-1,Overloaded,ElectroCharged,-1,Superconduct,Quicken,Swirl,Cristallize],
	[-1,Melt,Frozen,Superconduct,-1,-1,Swirl,Cristallize],
	[-1,Burning,Bloom,Quicken,-1,-1,-1,-1],
	[-1,Swirl,Swirl,Swirl,Swirl,-1,-1,-1],
	[-1,-1,-1,-1,-1,-1,-1,-1]
];

function Vaporize(_user,_target)
{
	//var _elementalMastery = _user.elementalMastery;
	var _elementalMastery = 0;
	var _reactionMultiplier = 1.5 // or 2.0;
	if _target.affectedElement == ELEMENT.PYRO _reactionMultiplier = 2.0
	var _elementalMasteryBonus = 2.78 * (_elementalMastery/(_elementalMastery + 1400)) * 100;
	var _amplifyingMultiplier = _reactionMultiplier * (1 + _elementalMasteryBonus);
	
	instance_create_depth
	(
		_target.x,
		_target.y-10,
		_target.depth-1,
		oBattleFloatingText,
		{font: fnM5x7,col: COLORS[ELEMENT.HYDRO], text: "VAPORIZE"}
	);
	
	return _amplifyingMultiplier
}

function Overloaded(_user,_target)
{
	var _elementalMastery = 0;
	var _reactionMultiplier = 2.75
	var _levelMultiplier = 17.165605
	var _elementalMasteryBonus = 16 * _elementalMastery/(_elementalMastery + 2000) * 100;
	var _resMultiplier = _target.res[ELEMENT.PYRO]
	var _damage = _reactionMultiplier * _levelMultiplier * (1 + _elementalMasteryBonus)
	
	instance_create_depth(
		_target.x,
		_target.y,
		_target.depth-1,
		oExplodes,
		{damage: _damage}
	);
	
	instance_create_depth
	(
		_target.x,
		_target.y-10,
		_target.depth-1,
		oBattleFloatingText,
		{font: fnM5x7,col: COLORS[ELEMENT.ELECTRO], text: "OVERLOADED"}
	);
	
	return 1
}

function Melt(_user,_target)
{
	//var _elementalMastery = _user.elementalMastery;
	var _elementalMastery = 0;
	var _reactionMultiplier = 1.5 // or 1.5;
	if _target.affectedElement == ELEMENT.CRYO _reactionMultiplier = 2.0
	var _elementalMasteryBonus = 2.78 * (_elementalMastery/(_elementalMastery + 1400)) * 100;
	var _amplifyingMultiplier = _reactionMultiplier * (1 + _elementalMasteryBonus);
	
	instance_create_depth
	(
		_target.x,
		_target.y-10,
		_target.depth-1,
		oBattleFloatingText,
		{font: fnM5x7,col: COLORS[ELEMENT.CRYO], text: "MELT"}
	);
	
	return _amplifyingMultiplier
}

function Burning()
{
	
}

function Swirl()
{
	
}

function Cristallize()
{
	
}

function ElectroCharged()
{
	
}

function Frozen(_user,_target)
{
	with _target
	{
		previousState = state;
		state = EntityStateFrozen;
	}
}

function Bloom()
{
	
}

function Superconduct()
{
	
}

function Quicken()
{
	
}