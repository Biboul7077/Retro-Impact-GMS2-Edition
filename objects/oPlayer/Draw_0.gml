if !inWater draw_sprite(sShadow,0,floor(x),floor(y));

draw_sprite_ext(
	sprite_index,
	image_index,
	floor(x),
	floor(y - z),
	image_xscale,
	image_yscale,
	image_angle,
	image_blend,
	image_alpha
);

if state = PlayerStateAttack
{
	var _dir = point_direction(x,y,mouse_x,mouse_y);
	var _xOffset = lengthdir_x(16, _dir);
	var _yOffset = lengthdir_y(16, _dir);
	draw_sprite_ext(sAttackSlash,-1,x+_xOffset,y+_yOffset,1,1,_dir,c_white,1);
}

if state = PlayerStateFree
{
	var _activateX = x + lengthdir_x(10, direction);
	var _activateY = y + lengthdir_y(10, direction);
	var _activateSize = 4;
	var _activateList = ds_list_create();
	activate = noone;
	var _entitiesFound = collision_rectangle_list(
		_activateX - _activateSize,
		_activateY - _activateSize,
		_activateX + _activateSize,
		_activateY + _activateSize,
		pEntity,
		false,
		true,
		_activateList,
		true
	);
	
	while _entitiesFound > 0
	{
		var _check = _activateList[| --_entitiesFound];
		if _check != global.iLifted && _check.entityActivateScript != -1
		{
			activate = _check;
			draw_sprite(sInteractNPC,0,activate.x - 12, activate.y - 24);
			break;
		}
	}
	
	ds_list_destroy(_activateList);
}