function ChestDrop(_mora,_advXp,_items)
{
	global.playerMoney += _mora;
	ChangeAdventureXp(_advXp);
	with activate
	{
		DropItems(x,y,_items)
	
		entityActivateScript = -1;
		state = ChestOpened;
	}
}

function ChestClosed()
{
	var _condition = script_execute(ChestOpeningRequirement);
	if _condition
	{
		state = ChestFree();
		entityActivateScript = ChestDrop;
	}
}

function ChestFree()
{
	//Does Nothing
}

function ChestOpened()
{
	image_speed = 1.0;
	
	show_debug_message("balise")
	
	if image_index + (sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps)) >= image_number
	{
		instance_destroy();
	}
}