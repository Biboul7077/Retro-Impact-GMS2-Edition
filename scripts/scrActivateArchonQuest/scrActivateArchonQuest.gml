function ActivateWanderersTrail()
{
	switch (global.questStatus.WanderersTrail) {
	    case 0: //not started
	    {
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["WANDERERS_TRAIL_Part1"]],
					[CutsceneWait,[.5]],
					[CutsceneInstanceDestroy,[0,0,oPaimon]],
					[CutsceneInstanceCreate,[264,1200,"Instances",oPaimon]]
				]
			}
			global.questStatus.WanderersTrail = 1;
		}
		break;
		
	    case 1: //Upon approaching the cliff
	    {
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["WANDERERS_TRAIL_Part2"]],
					[CutsceneWait,[.5]],
					[CutsceneInstanceDestroy,[0,0,oPaimon]],
					[CutsceneInstanceCreate,[72,1328,"Instances",oPaimon]]
				]
			}
			global.questStatus.WanderersTrail = 2;
		}
		break;
		
		case 2: //After climbing the cliff
		{
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["WANDERERS_TRAIL_Part3"]],
					[CutsceneWait,[.5]],
					[CutsceneInstanceDestroy,[0,0,oPaimon]]
				]
			}
			global.adventureXP += 225;
			global.playerMoney += 975;
			global.questStatus.WanderersTrail = 3;
		}
		break;
	}
}

function ActivateBirdEyeView()
{
	switch (global.questStatus.BirdEyeView) {
	    case 0: //Approach the ledge
	    {
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["BIRD_EYE_VIEW_Part1"]],
					[CutscenePlaySound,[mscAcquaintance,PRIO_MUSIC,false]],
					[CutsceneChangeCameraFocus,[oStatueOfSeven]],
					[CutsceneWait,[17]],
					[CutsceneChangeCameraFocus,[oPlayer]],
					[CutsceneDialogue,["BIRD_EYE_VIEW_Part2"]],
					[CutsceneChangeCameraFocus,[oPaimon]],
					[CutsceneWait,[.2]],
					[CutsceneMoveChar,[oPaimon, 384, 232, false, 2]],
					[CutsceneWait,[1]],
					[CutsceneChangeCameraFocus,[oPlayer]]
				]
			}
			global.questStatus.BirdEyeView = 2;
		}
		break;
		
	    case 1: //If the player walks away from the quest area
	    {
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			var _dir = point_direction(oPlayer.x,oPlayer.y,x,y)
			var _xTo = x + lengthdir_x(48, _dir);
			var _yTo = y + lengthdir_y(48, _dir);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["BIRD_EYE_VIEW_WalkAway"]],
					[CutsceneWait,[.5]],
					[CutsceneMoveChar,[oPlayer, _xTo, _yTo, false, 2]],
				]
			}
			global.questStatus.BirdEyeView = 2;
		}
		break;
		
		case 2: //Follow Paimon to the Statue of the Seven
		{
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["BIRD_EYE_VIEW_Part3"]],
					[CutsceneWait,[.5]]
				]
			}
			global.adventureXP += 225;
			global.playerMoney += 975;
			global.questStatus.BirdEyeView = 3;
			with oPaimon
			{
				entityActivateScript = -1;
			}
			with oStatueOfSeven
			{
				entityActivateScript = ActivateBirdEyeView;
			}
		}
		break;
			
		case 3: //Interacting with the Statue of the Seven
		{
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneChangeCameraFocus,[oStatueOfSeven]],
					[CutsceneWait,[3]],
					[CutsceneDialogue,["STATUE_SEVEN_BirdEyeView"]],
					[CutsceneWait,[.5]],
					[CutsceneChangeCameraFocus,[oPlayer]],
					[CutscenePlaySound,[mscWindWashedMoutains,PRIO_MUSIC,true]],
					[CutsceneInstanceDestroy,[0,0,oPaimon]],
					[CutsceneInstanceCreate,[112,264,"Instances",oPaimon,[ActivateUnexpectedPower,[-1]]]]
				]
			}
			global.adventureXP += 225;
			global.playerMoney += 975;
			global.questStatus.BirdEyeView = 4;
			with oStatueOfSeven
			{
				entityActivateScript = ActivateStatue;
			}
		}
		break;
	}
}

function ActivateUnexpectedPower()
{
	switch (global.questStatus.UnexpectedPower) {
	    case 0: //After communing with Anemo
	    {
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["UNEXPECTED_POWER_Part1"]],
					[CutsceneWait,[.5]],
					[CutsceneDialogue,["UNEXPECTED_POWER_Part4"]]
				]
			}
			with oPaimon
			{
				entityActivateScript = -1;
			}
			with oTriggerBloc
			{
				triggerScript = ActivateUnexpectedPower;
				triggerQuest = global.questStatus.UnexpectedPower;
			}
			global.questStatus.UnexpectedPower = 1;
		}
		break;
		
	   case 1: //Defeat the slimes
		{
			if !instance_exists(oTextbox)
			{
				enemyArray = [oPyroSlime]
				SpawnEnemies(x, y, enemyArray, 0);
				global.questStatus.UnexpectedPower = 2;
			}
		}
		break;
		
		case 2: //Use Elemental Burst
		{
			var _num = instance_number(oPyroSlime);
			if (_num <= 0)
			{
				global.questStatus.UnexpectedPower = 3;
				with oPaimon
				{
					entityActivateScript = ActivateUnexpectedPower;
				}
				instance_destroy();
			}
		}
		break;
		
		case 3: //After defeating the slimes
		{
			var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
			with _instScene
			{
				sceneInfo = [
					[CutsceneDialogue,["UNEXPECTED_POWER_Part5"]]
				]
			}
			global.adventureXP += 250;
			global.playerMoney += 1100;
			global.questStatus.UnexpectedPower = 11;
		}
		break;
	}
}