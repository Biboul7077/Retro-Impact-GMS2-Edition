visible = (room == rMainMenu) ? false : true;
device = InputPlayerGetDevice();

if global.gamePaused
{
	keyUp = InputPressed(INPUT_VERB.UP);
	keyDown = InputPressed(INPUT_VERB.DOWN);
	keyRight = InputPressed(INPUT_VERB.RIGHT);
	keyLeft = InputPressed(INPUT_VERB.LEFT);
	keyEnter = InputPressed(INPUT_VERB.ACCEPT);
	
	var _dsGrid = menuPages[page];
	var _dsHeight = ds_grid_height(_dsGrid);
	
	if inputting
	{
		switch _dsGrid[# 1, menuOptions[page]] 
		{
			case MENU_ELEMENT_TYPE.SHIFT:
				var _inputShift = keyRight - keyLeft;
				if _inputShift != 0
				{
					_dsGrid[# 3, menuOptions[page]] += _inputShift;
					_dsGrid[# 3, menuOptions[page]] = clamp(_dsGrid[# 3, menuOptions[page]], 0, array_length(_dsGrid[# 4, menuOptions[page]]) - 1);
				}
				break;
			case MENU_ELEMENT_TYPE.SLIDER:
				var _inputSlider = (keyRight - keyLeft)*0.05;
				if _inputSlider != 0
				{
					_dsGrid[# 3, menuOptions[page]] += _inputSlider;
					_dsGrid[# 3, menuOptions[page]] = clamp(_dsGrid[# 3, menuOptions[page]], 0, array_length(_dsGrid[# 4, menuOptions[page]]) - 1);
				}
				break;
			case MENU_ELEMENT_TYPE.TOGGLE:
				var _inputToggle = keyRight - keyLeft;
				if _inputToggle != 0
				{
					_dsGrid[# 3, menuOptions[page]] += _inputToggle;
					_dsGrid[# 3, menuOptions[page]] = clamp(_dsGrid[# 3, menuOptions[page]], 0, 1);
				}
				break;
			case MENU_ELEMENT_TYPE.INPUT:
			
				InputDeviceSetRebinding(device, true);
				
				if InputDeviceGetRebinding(device)
				{
					var _newbinding = InputDeviceGetRebindingResult(device);
					
					if _newbinding != undefined
					{
						InputBindingSetSafe(InputDeviceIsGamepad(device),_dsGrid[# 3, menuOptions[page]], _newbinding);
						InputDeviceSetRebinding(device, false);
						inputting = false;
					}
				}
				break;
		}
	} else {
		var _change = keyDown - keyUp;
		if _change != 0
		{
			menuOptions[page] += _change;
		
			if menuOptions[page] > _dsHeight - 1 menuOptions[page] = 0;
			if menuOptions[page] < 0 menuOptions[page] = _dsHeight - 1;
		}
	}
	
	if keyEnter
	{
		switch _dsGrid[# 1, menuOptions[page]] 
		{
			case MENU_ELEMENT_TYPE.SCRIPT_RUNNER: script_execute(_dsGrid[# 2, menuOptions[page]]); break;
			case MENU_ELEMENT_TYPE.PAGE_TRANSFER: page = _dsGrid[# 2, menuOptions[page]]; break;
			case MENU_ELEMENT_TYPE.SHIFT:
			case MENU_ELEMENT_TYPE.SLIDER:
			case MENU_ELEMENT_TYPE.TOGGLE: if inputting script_execute(_dsGrid[# 2, menuOptions[page]], _dsGrid[# 3, menuOptions[page]]);
			case MENU_ELEMENT_TYPE.INPUT:
				inputting = !inputting;
				break;
		}
		audio_play_sound(sndButtonClick, PRIO_FX, false);
	}
}