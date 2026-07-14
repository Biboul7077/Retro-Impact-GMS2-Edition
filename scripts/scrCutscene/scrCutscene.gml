function CutsceneWait(_duration)
{
	timer++;
	
	if timer >= _duration * 60
	{
		timer = 0;
		CutsceneEndAction();
	}
}

function CutsceneEndAction()
{
	scene++;
	if scene > array_length(sceneInfo)-1 
	{
		oPlayer.state = PlayerStateFree;
		instance_destroy();
	}
}

function CutscenePlaySound(_snd,_priority,_loops)
{
	if !audio_is_playing(_snd)
	{
		audio_stop_all();
		audio_play_sound(_snd,_priority,_loops);
	}
	
	CutsceneEndAction();
}

function CutsceneInstanceCreate(_x,_y,_layer,_obj,_entityActivate = -1)
{
	var _inst = instance_create_layer(_x,_y,_layer,_obj);
	if _entityActivate != -1
	{
		with _inst
		{
			entityActivateScript = _entityActivate[0];
			entityActivateArgs = _entityActivate[1];
		}
	}
	
	CutsceneEndAction();
	
	return _inst;
}

function CutsceneInstanceDestroy(_x,_y,_obj)
{
	var _inst = instance_nearest(_x,_y,_obj)
	
	instance_destroy(_inst);
	
	CutsceneEndAction();
}

function CutsceneChangeVariable(_obj,_varName, _value)
{
	with _obj
	{
		variable_instance_set(id,_varName,_value);
	}
	
	CutsceneEndAction();
}

function CutsceneDialogue(_textID)
{
	if !instance_exists(oTextbox)
	{
		with instance_create_depth(0,0, -9999, oTextbox)
		{
			DialogueRepertory(_textID);
		}
	}
}

function CutsceneMoveChar(_obj,_x,_y,_relative,_spd)
{
	with _obj
	{
		xTo = _relative ? x + _x : _x;
		yTo = _relative ? y + _y : _y;
		
		var _distanceToGo = point_distance(x,y,xTo, yTo);
		if _distanceToGo > _spd
		{
			dir = point_direction(x,y,xTo, yTo);
			hSpeed = lengthdir_x(_spd, dir);
			vSpeed = lengthdir_y(_spd, dir);
			
			EnemyCollision();
		} else {
			x = xTo;
			y = yTo;
			with oCutscene CutsceneEndAction();
		}
	}
}

function CutsceneChangeCameraFocus(_obj)
{
	with oCamera
	{
		follow = _obj;
	}
	
	CutsceneEndAction();
}