function PlayerStateFree()
{
	//-------------------	MOVEMENT		-------------------//
	hSpeed = lengthdir_x(inputMagnitude * speedWalk, inputDirection);
	vSpeed = lengthdir_y(inputMagnitude * speedWalk, inputDirection);

	PlayerCollisionSolid()

	//-------------------	UPDATE SPRITE	-------------------//
	var _oldSprite = sprite_index;
	if inputMagnitude != 0
	{
		direction = inputDirection;
		sprite_index = sprWalk;
		if animationEnd
		{
			var _footStepSound = choose(sndWalks_1,sndWalks_2,sndWalks_3);
			audio_play_sound(_footStepSound, PRIO_FX,false,4.5);
		}
	} else sprite_index = sprIdle;
	if _oldSprite != sprite_index localFrame = 0;

	PlayerAnimateSprite();
	
	if keyDodge
	{
		moveDistanceRemaining = distanceDodge;
		state = PlayerStateRoll;
	}
	
	if keyAttack
	{
		state = PlayerStateAttack;
		attackState = attackScript[TALENTS.NORMAL_ATTACK];
	}
	
	if keySkill
	{
		state = PlayerStateAttack;
		attackState = attackScript[TALENTS.SKILL];
	}
	
	if keyBurst
	{
		state = PlayerStateAttack;
		attackState = attackScript[TALENTS.BURST];
	}
	
	if keyActivate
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
				break;
			}
		}
		
		ds_list_destroy(_activateList);
		
		if activate == noone || activate.entityActivateScript == -1
		{
			if global.iLifted != noone
			{
				PlayerThrow();
			}
		}
		else
		{
			script_execute_ext(activate.entityActivateScript, activate.entityActivateArgs);
			
			if activate.entityNPC
			{
				with activate
				{
					direction = point_direction(x, y, other.x, other.y);
					image_index = CARDINAL_DIR;
				}
			}
		}
	}
	
	if inWater
	{
		state = PlayerStateSwim;
		sprIdle = sBiboulFloat;
		sprWalk = sBiboulSwim;
	}
}