function ChangeWindowMode(_value)
{
	switch _value
	{
		case 0: window_set_fullscreen(true); break;
		case 1: window_set_fullscreen(false); break;
	}
}

function ChangeResolution(_value)
{
	switch _value
	{
		case 0: window_set_size(384,216); global.resolution = RESOLUTIONS._384X216; break;
		case 1: window_set_size(768,432); global.resolution = RESOLUTIONS._768X432; break;
		case 2: window_set_size(1152,648); global.resolution = RESOLUTIONS._1152X648; break;
		case 3: window_set_size(1536,874); global.resolution = RESOLUTIONS._1536X874; break;
		case 4: window_set_size(1920,1080); global.resolution = RESOLUTIONS._1920X1080; break;
	}
}

function ChangeLanguage(_value)
{
	global.locale = _value;
}

function ChangeVolume(_gain)
{
	var _type = menuOptions[page];
	
	switch _type
	{
		case 0: audio_master_gain(_gain); break;
		case 1: audio_group_set_gain(SFX, _gain); break;
		case 2: audio_group_set_gain(Musique, _gain); break;
	}
}

function ChangeDifficulty(){

}

function ChangeControl(_key,_isController)
{
	
}