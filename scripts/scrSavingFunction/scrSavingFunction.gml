function SaveGame()
{
	var _arrayParty = []
	for (var i = 0; i < array_length(global.party); ++i)
	{
		var _indexChar = array_find_index(
			global.playableChar,
			function(_element, i)
			{
				return (_element == global.party[i])
			}
		)
		array_push(_arrayParty,_indexChar);
	}
	
    var _data = {
        room: room,
        adventureRank: global.adventureRank,
        adventureXP: global.adventureXP,
        worldLevel: global.worldLevel,

        playableChar: global.playableChar,
		playerPartyArray: _arrayParty,

        playerMoney: global.playerMoney,

        targetX: global.targetX,
        targetY: global.targetY,

        questStatus: global.questStatus
    };

    var _string = json_stringify(_data);

    SaveStringToFile($"save{global.gameSlot}.sav", _string);
}

function SaveSettings()
{
	var _data = {
        keybinds: [global.keyUp, global.keyLeft, global.keyDown, global.keyRight],
        resolution: global.resolution,
		lang: global.locale
    };

    var _string = json_stringify(_data);

    SaveStringToFile($"config.sav", _string);
}

function SaveStringToFile(_filename, _string)
{
	var _buffer = buffer_create(string_byte_length(_string)+1, buffer_fixed, 1);
	buffer_write(_buffer, buffer_string, _string);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
}