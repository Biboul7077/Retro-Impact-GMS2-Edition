instance_deactivate_all(true);
instance_activate_object(__InputUpdateController);

isCooking = false;
isShowingResult = false;
alphaShowingResult = 0;
selectedRecipe = -1;
targetX = 80;
targetBorder = 40;
cursorX = 0;

function CookRecipe(_recipe)
{
	var _cursorSpeed = 1;
	var _cursorMax = 320;
	cursorX += _cursorSpeed;
	if cursorX == _cursorMax
	{
		isCooking = false;
		cursorX = 0;
	}

	var _targetBorderLeft = targetX - targetBorder;
	var _targetBorderRight = targetX + targetBorder;
	if InputPressed(INPUT_VERB.ACCEPT)
	{
		if _targetBorderLeft <= cursorX && cursorX <= _targetBorderRight
		{
			Cook(_recipe);
			isShowingResult = true;
		}
		isCooking = false;
		cursorX = 0;
	}
}

function QuitCooking()
{
	instance_activate_all();
	instance_destroy();
}