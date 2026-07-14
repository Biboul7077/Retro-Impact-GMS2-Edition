switch (global.questStatus.WanderersTrail) {
	case 0: //not started
	{
		//nothing happens
	}
	break;
	
	case 1: //Upon approaching the cliff
	{
		x = 264;
		y = 1200;
	}
	break;
		
	case 2: //After climbing the cliff
	{
		x = 72;
		y = 1328;
	}
	break;
		
	case 3: // Quest finished
	{
		instance_destroy();
	}
	break;
}