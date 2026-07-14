instance_deactivate_all(true);

units = [];
turn = 0;
iteration = 0;
unitTurnOrder = [];
unitRenderOrder = [];

turnCount = 0;
roundCount = 0;
iterationCount = 0;
battleWaitTimeFrames = 30;
battleWaitTimeRemaining = 0;
battleText = "";
currentUser = noone;
currentAction = -1;
currentTargets = noone;

cursor = 
{
	activeUser: noone,
	activeTarget: noone,
	activeAction: -1,
	targetSide: [-1],
	targetIndex: 0,
	targetAll: false,
	confirmDelay: 0,
	active: false
};

//Make enemies
for (var i = 0; i < array_length(enemies); ++i)
{
    enemyUnits[i] = instance_create_depth(x+102+(i*10), y+86+(i*20), depth-10, oBattleUnitEnemy, enemies[i]);
	array_push(units, enemyUnits[i]);
}

//Make party
for (var i = 0; i < array_length(global.party); ++i)
{
    partyUnits[i] = instance_create_depth(x+282+(i*10), y+86+(i*20), depth-10, oBattleUnitPC, global.party[i]);
	array_push(units, partyUnits[i]);
}

//Shuffle turn order
unitTurnOrder = array_shuffle(units);

//Get render order
RefreshRenderOrder = function()
{
	unitRenderOrder = [];
	array_copy(unitRenderOrder,0,units,0,array_length(units));
	array_sort(unitRenderOrder,function(_1, _2)
	{
		return _1.y - _2.y
	});
}
RefreshRenderOrder();

function BattleStateSelectAction()
{
	if !instance_exists(oMenu)
	{
		var _unit = unitTurnOrder[turn];
	
		if !instance_exists(_unit) || _unit.hp <= 0
		{
			BattleStateVictoryCheck();
			exit;
		}
		if _unit.object_index == oBattleUnitPC
		{
			var _menuOptions = [];
			var _subMenus = {};
			
			var _actionsList = _unit.actions;
			
			for (var i = 0; i < array_length(_actionsList); ++i)
			{
			    var _action = _actionsList[i];
				var _available = true;
				var _nameAndCount = _action.name;
				
				if (_action.subMenu == -1)
				{
					array_push(_menuOptions, [_nameAndCount, MenuSelectAction, [_unit, _action], _available]);
				}
				else
				{
					if is_undefined(_subMenus[$ _action.subMenu])
					{
						variable_struct_set(_subMenus, _action.subMenu, [[_nameAndCount, MenuSelectAction, [_unit, _action], _available]]);
					}
					else
					{
						array_push(_subMenus[$ _action.subMenu], [_nameAndCount, MenuSelectAction, [_unit, _action], _available]);
					}
				}
			}
			
			var _subMenusArray = variable_struct_get_names(_subMenus)
			for (var i = 0; i < array_length(_subMenusArray); ++i)
			{
			    array_push(_subMenus[$ _subMenusArray[i]], ["Back", MenuGoBack, -1, true]);
				array_push(_menuOptions, [_subMenusArray[i], SubMenu, [_subMenus[$ _subMenusArray[i]]], true]);
			}
			
			Menu(x+42, y+128, _menuOptions, , 74, 60);
		}
		else
		{
			var _enemyAction = _unit.AIscript();
			if _enemyAction != -1 BeginAction(_unit.id, _enemyAction[0], _enemyAction[1])
		}
	}
}

function BeginAction(_user, _action, _targets)
{
	currentUser = _user;
	currentAction = _action;
	currentTargets = _targets;
	if is_array(_action.combo) iteration = irandom_range(_action.combo[0],_action.combo[1]);
	if !is_array(currentTargets) currentTargets = [currentTargets];
	battleText = string_ext(_action.description, [_user.name, iteration]);
	battleWaitTimeRemaining = battleWaitTimeFrames;
	with _user
	{
		acting = true;
		if !is_undefined(_action[$ "userAnimation"]) && !is_undefined(_user.sprites[$ _action.userAnimation])
		{
			sprite_index = sprites[$ _action.userAnimation];
			image_index = 0;
		}
	}
	battleState = BattleStatePerformAction;
}

function BattleStatePerformAction()
{
	//If animation etc... is still playing
	if currentUser.acting
	{
		//When it ends, perform action effect if it exists
		if currentUser.image_index >= currentUser.image_number-1
		{
			with currentUser
			{
				sprite_index = sprites.idle;
				image_index = 0;
				acting = false;
			}
			
			if variable_struct_exists(currentAction, "effectSprite")
			{
				if currentAction.effectOnTarget == MODE.ALWAYS || (currentAction.effectOnTarget == MODE.VARIES && array_length(currentTargets) <= 1)
				{
					for (var i = 0; i < array_length(currentTargets); ++i)
					{
					    instance_create_depth(currentTargets[i].x,currentTargets[i].y,currentTargets[i].depth-1,oBattleEffect,{sprite_index:currentAction.effectSprite});
					}
				}
				else
				{
					var _effectSprite = currentAction.effectSprite;
					if variable_struct_exists(currentAction, "effectSpriteNoTarget") _effectSprite = currentAction.effectSpriteNoTarget;
					instance_create_depth(x,y,depth-100,oBattleEffect,{sprite_index:_effectSprite});
				}
			}
			currentAction.func(currentUser, currentTargets, iterationCount);
			if currentAction.soundEffect != -1
			{
				audio_sound_pitch(currentAction.soundEffect, random_range(0.8,1.2))
				audio_play_sound(currentAction.soundEffect, PRIO_FX, false);
			}
		}
	}
	else
	{
		if !instance_exists(oBattleEffect)
		{
			battleWaitTimeRemaining--
			if battleWaitTimeRemaining == 0
			{
				iterationCount ++;
				battleState = BattleStateVictoryCheck;
			}
		}
	}
}

function BattleStateVictoryCheck()
{
	RefreshPartyHealthOrder = function(){
		partyUnitsByHP = []
		array_copy(partyUnitsByHP,0,partyUnits,0,array_length(partyUnits));
		array_sort(partyUnitsByHP,function(_1,_2){
			return _2.hp - _1.hp
		});
	}
	RefreshPartyHealthOrder();
	
	RefreshEnemyHealthOrder = function(){
		enemyUnitsByHP = []
		array_copy(enemyUnitsByHP,0,enemyUnits,0,array_length(enemyUnits));
		array_sort(enemyUnitsByHP,function(_1,_2){
			return _2.hp - _1.hp
		});
	}
	RefreshEnemyHealthOrder();
	
	if partyUnitsByHP[0].hp <= 0
	{
		game_end();
	}
	
	if enemyUnitsByHP[0].hp <= 0
	{
		for (var i = 0; i < array_length(global.party); ++i) {
		    global.party[i].hp = partyUnits[i].hp
		}
		audio_stop_all();
		audio_play_sound(mscWindWashedMoutains,PRIO_MUSIC,true);
		instance_activate_all();
		instance_destroy(creator);
		instance_destroy();
	}
	
	if iterationCount < iteration && currentTargets[0].hp > 0
	{
		currentUser.acting = true;
		battleWaitTimeRemaining = battleWaitTimeFrames;
		battleState = BattleStatePerformAction;
	}
	else
	{
		battleState = BattleStateTurnProgression;
	}
}

function BattleStateTurnProgression()
{
	battleText = "";
	turnCount++;
	turn++;
	iterationCount = 0;
	iteration = 0;
	//Loop turns
	if turn > array_length(unitTurnOrder) - 1
	{
		turn = 0;
		roundCount++;
	}
	battleState = BattleStateSelectAction;
}

audio_stop_all();
audio_play_sound(mscHisResolution,PRIO_MUSIC, true);
battleState = BattleStateSelectAction;