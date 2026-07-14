if !instance_exists(oTransition) && oUI.visible && !instance_exists(oCutscene)
{
	if  InputPressed(INPUT_VERB.PAUSE)
	{
		global.gamePaused = !global.gamePaused;
	
		if global.gamePaused
		{
			with(all)
			{
				gamePausedImageSpeed = image_speed;
				image_speed = 0;
			}
		}
		else
		{
			with (all)
			{
				image_speed = gamePausedImageSpeed;
				SaveSettings();
			}
		}
	}
	if !window_has_focus()
	{
		global.gamePaused = true;
		with(all)
		{
			gamePausedImageSpeed = image_speed;
			image_speed = 0;
		}
	}
}