function PlayerStateHook()
{
	hSpeed = 0;
	vSpeed = 0;
	
	//Initiate State
	if sprite_index != sprHook
	{
		hook = 0;
		hookX = 0;
		hookY = 0;
		hookStatus = HOOKSTATUS.EXTENDING;
		hookedEntity = noone;
		
		sprite_index = sprHook;
		image_index = CARDINAL_DIR;
		image_speed = 0;
	}
	
	//Extend-Retract Hook
	var _speedHookTemp = speedHook;
	if hookStatus != HOOKSTATUS.EXTENDING _speedHookTemp *= -1;
	hook += _speedHookTemp;
	switch image_index
	{
		case 0: hookX = hook; break;
		case 1: hookY = -hook; break;
		case 2: hookX = -hook; break;
		case 3: hookY = hook; break;
	}
	
	//Hookshot state machine
	switch hookStatus
	{
		case HOOKSTATUS.EXTENDING:
		{
			//Finish extending
			if hook >= distanceHook hookStatus = HOOKSTATUS.MISSED
			
			//Check for hit
			var _hookHit = collision_circle(x + hookX, y + hookY, 4, pEntity, false, true);
			if _hookHit != noone && global.iLifted != _hookHit
			{
				//act depending on what is hit
				switch _hookHit.entityHookable
				{
					default: //not hookable
					{
						if object_is_ancestor(_hookHit.object_index,pEnemy)
						{
							HurtEnemy(_hookHit,1,id,5,ELEMENT.PHYSICAL);
							hookStatus = HOOKSTATUS.MISSED;
						}
						else
						{
							if _hookHit.entityHitScript != -1
							{
								with _hookHit script_execute(entityHitScript);
								hookStatus = HOOKSTATUS.MISSED;
							}
						}
					}
					break;
					case 1:
					{
						hookStatus = HOOKSTATUS.PULLTOPLAYER;
						hookedEntity = _hookHit;
					}
					break;
					case 2:
					{
						hookStatus = HOOKSTATUS.PULLTOENTITY;
						hookedEntity = _hookHit;
					}
					break;
				}
			}
		}
		break;
		
		//Pull the entity towards the hooked player
		case HOOKSTATUS.PULLTOPLAYER:
		{
			with hookedEntity
			{
				x = other.x + other.hookX;
				y = other.y + other.hookY;
			}
		}
		break;
		
		//Pull the player towards the hooked entity
		case HOOKSTATUS.PULLTOENTITY:
		{
			switch image_index
			{
				case 0:x += speedHook; break;
				case 1:y -= speedHook; break;
				case 2:x -= speedHook; break;
				case 3:y += speedHook; break;
			}
		}
		break;
	}
	
	//Finish retract and end state
	if hook <= 0
	{
		hookedEntity = noone;
		state = PlayerStateFree;
	}
}