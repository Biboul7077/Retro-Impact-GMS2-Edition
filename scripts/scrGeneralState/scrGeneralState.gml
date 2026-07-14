function EntityStateFrozen()
{
	frozeTimer --;
	
	if frozeTimer <= 0
	{
		state = previousState;
	}
}