if !keyPressed
{
	titleVisible = min(1, titleVisible + 0.01);
}
else
{
	titleVisible = max(0, titleVisible - 0.01);
	slotsVisible = min(1, slotsVisible + 0.01);
}

var _keyUp = InputPressed(INPUT_VERB.UP);
var _keyDown = InputPressed(INPUT_VERB.DOWN);

slotSelected += _keyDown - _keyUp;
if slotSelected < 0 slotSelected = 2;
if slotSelected > 2 slotSelected = 0;

if keyPressed && !loadingStarted && slotsVisible == 1
{
	if InputPressed(INPUT_VERB.ACCEPT)
	{
		global.gameSlot = slotSelected;
		if !LoadGame(global.gameSlot)
		{
			audio_play_sound(sndEnterWorld,PRIO_FX,false);
			RoomTransition(TRANS_TYPE.SLIDE, rStormbearerCoast);
		}
		loadingStarted = true;
	}
	else if InputPressed(INPUT_VERB.CANCEL)
	{
		file_delete($"Save{slotSelected}.sav")
		slotData[slotSelected] = -1;
	}
}

if InputPressedMany([INPUT_VERB.CANCEL,INPUT_VERB.ACCEPT,INPUT_VERB.UP,INPUT_VERB.DOWN]) && (slotsVisible == 1 || titleVisible == 1)
{
	keyPressed = true;
	audio_play_sound(sndButtonClick,PRIO_FX,false);
}