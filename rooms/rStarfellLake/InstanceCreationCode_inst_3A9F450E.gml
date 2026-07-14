if global.questStatus.WanderersTrail >= 3 && global.questStatus.UnexpectedPower < 10
{
	switch (global.questStatus.BirdEyeView) {
		case 0: //Approach the ledge
		{
			//nothing happens
		}
		break;
		
		case 2: //Follow Paimon to the Statue of the Seven
		{
			x = 384;
			y = 232;
		}
		break;
		
		case 3: //Follow Paimon to the Statue of the Seven
		{
			x = 384;
			y = 232;
		}
		break;
	
		case 4: // Quest finished
		{
			x = 112;
			y = 264;
			entityActivateScript = ActivateUnexpectedPower;
		}
		break;
	}
} else {
	instance_destroy();
}