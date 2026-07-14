function NewEncounter(_enemies, _bg)
{
	instance_create_depth
	(
		camera_get_view_x(view_camera[0]),
		camera_get_view_y(view_camera[0]),
		-9999,
		oBattle,
		{enemies: _enemies, creator: id, battleBackground: _bg}
	);
}

function BattleChangeHP(_target, _amount, _element = ELEMENT.PHYSICAL, _AliveDeadOrEither = 0, _isCrit = 0)
{
	var _failed = false;
	if _AliveDeadOrEither == 0 && _target.entityHP <= 0 _failed = true;
	if _AliveDeadOrEither == 1 && _target.entityHP > 0 _failed = true;
	
	var _col = COLORS[_element];
	if _amount > 0 _col = c_lime;
	if _amount == 0
	{
		_col = c_gray;
		_amount = "immune";
	}
	if _failed
	{
		_col = c_white;
		_amount = "failed";
	}
	instance_create_depth
	(
		_target.x,
		_target.y,
		_target.depth-1,
		oBattleFloatingText,
		{font: fnM5x7,col: _col, text: string(_amount)}
	);
	if !_failed _target.entityHP = clamp(_target.entityHP + _amount, 0, _target.entityHPMax);
}