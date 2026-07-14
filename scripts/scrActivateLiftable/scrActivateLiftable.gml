/// @desc ActivateLiftable(_id)
/// @arg {object_id} _id

function ActivateLiftable(_id)
{
    if global.iLifted == noone
    {
        PlayerActOutAnimation(sprLift);
        
		sprIdle = sBiboulCarry;
		sprWalk	= sBiboulRunCarry;
		
        global.iLifted = _id;
        with global.iLifted
        {
            lifted = true;
            persistent = true;
        }
    }
}