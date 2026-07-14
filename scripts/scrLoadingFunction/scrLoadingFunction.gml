function LoadGame(_slot)
{
    global.gameSlot = _slot;
    var _file = $"save{global.gameSlot}.sav";
    
    if (!file_exists(_file)) return false;

    var _json = LoadJSONFromFile(_file);

    global.adventureRank		= _json.adventureRank;
    global.adventureXP			= _json.adventureXP;
    global.worldLevel			= _json.worldLevel;
    global.questStatus			= _json.questStatus;
    global.playerMoney			= _json.playerMoney;
    global.playerX				= _json.targetX;
    global.playerY				= _json.targetY;
	
	//for (var i = 0; i < array_length(global.playableChar); ++i)
	//{
	//	global.playableChar[i].lv	= _json.playableChar[i].lv;
	//	global.playableChar[i].xp	= _json.playableChar[i].xp;
	//}
	
	for (var i = 0; i < array_length(_json.playerPartyArray); ++i)
	{
		var _indexChar = _json.playerPartyArray[i];
	    global.party[i] = global.playableChar[_indexChar];
	}
	
    RoomTransition(TRANS_TYPE.SLIDE, _json.room);

    return true;
}

function LoadSettings()
{
    var _file = "config.sav";
    
    if (!file_exists(_file)) return false;

    var _json = LoadJSONFromFile(_file);

    global.keyUp = _json.keybinds[0];
    global.keyLeft = _json.keybinds[1];
    global.keyDown = _json.keybinds[2];
    global.keyRight = _json.keybinds[3];
	global.resolution = _json.resolution;
	
	ChangeResolution(global.resolution);

    return true;
}

function LoadJSONFromFile(_filename)
{
	var _buffer = buffer_load(_filename)
	var _string = buffer_read(_buffer, buffer_string);
	buffer_delete(_buffer);
	
	var _json = json_parse(_string);
	return _json;
}