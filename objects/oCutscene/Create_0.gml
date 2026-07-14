sceneInfo = -1;
scene = 0;

timer = 0;

with oPlayer
{
	if state != PlayerStateLocked
	{
		lastState = state;
		state = PlayerStateLocked;
	}
}