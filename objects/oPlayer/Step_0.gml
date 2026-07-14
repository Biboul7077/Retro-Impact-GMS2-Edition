/// PLAYER INPUT
	//-------------------	INPUT MOVEMENT	-------------------//
	keyLeft		= InputCheck(INPUT_VERB.LEFT);
	keyRight	= InputCheck(INPUT_VERB.RIGHT);
	keyUp		= InputCheck(INPUT_VERB.UP);
	keyDown		= InputCheck(INPUT_VERB.DOWN);
	keyJump		= keyboard_check_pressed(vk_space);
	keyDodge	= InputPressed(INPUT_VERB.CANCEL);

	//-------------------	INPUT ACTION	-------------------//
	keyActivate	= InputCheck(INPUT_VERB.ACCEPT);
	keyItem		= keyboard_check_pressed(ord("W"));
	keyAttack	= InputPressed(INPUT_VERB.ACTION);
	keySkill	= InputPressed(INPUT_VERB.SKILL);
	keyBurst	= InputPressed(INPUT_VERB.BURST);

keyItemSelectUp		= keyboard_check_pressed(vk_shift);
keyItemSelectDown	= keyboard_check_pressed(vk_tab);

inputDirection = point_direction(0, 0, keyRight - keyLeft, keyDown - keyUp)
inputMagnitude = (keyRight - keyLeft != 0) || (keyDown - keyUp != 0)

if !global.gamePaused
{
	script_execute(state);
}

inWater = PlayerCollisionWater();

depth = -bbox_bottom;