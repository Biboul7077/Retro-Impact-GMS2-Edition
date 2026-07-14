function HurtPlayer(_direction, _force, _damage)
{
	if oPlayer.invulnerable <= 0
	{
		oPlayer.playerHP = max(0, oPlayer.playerHP - _damage);
		
		if oPlayer.playerHP > 0
		{
			with oPlayer
			{
				state = PlayerStateBonk;
				direction = _direction - 180;
				moveDistanceRemaining = _force;
				ScreenShake(2, 10);
				flash = 0.7;
				invulnerable = 60;
			}
		}
		else
		{
			with oPlayer state = PlayerStateDead;
		}
	}
}