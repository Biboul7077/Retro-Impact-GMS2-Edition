function ResumeGame()
{
	global.gamePaused = false;
	with (all)
	{
		image_speed = gamePausedImageSpeed;
		SaveSettings();
	}
}

function MainMenu()
{
	SaveGame();
	game_restart();
}

function ExitGame()
{
	SaveGame();
	game_end();
}