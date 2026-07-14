///@desc Initialize and Globals
randomize();

global.gameSlot		= 0;
global.gamePaused	= false;
global.textSpeed	= 0.75;

global.fullscreen = false;
global.resolution = RESOLUTIONS._1152X648;
ChangeResolution(global.resolution)

global.targetRoom	= -1;
global.targetX		= -1;
global.targetY		= -1;
global.targetDir	= -1;

global.adventureRank	= 1;
global.adventureXP		= 0;
global.adventureXPMax	= EXP_ADVENTURERANK[global.adventureRank];
global.worldLevel		= 0;

global.playerMoney		= 0;

global.currentQuest		= -1;
global.questStatus		= {
	TheHatQuest : 0,
	WanderersTrail : 0,
	BirdEyeView : 0,
	UnexpectedPower : 0,
	HuntingSlimeQuest : 0
}

global.playerInventory[INVENTORY.WEAPONS] = [[],-1];
global.playerInventory[INVENTORY.ARTIFACTS] = [[],-1];
global.playerInventory[INVENTORY.CHARACTERS] = [global.playerInventoryCharacter,sIconCharacterDevelopment];
global.playerInventory[INVENTORY.FOOD] = [global.playerInventoryFood,sIconFood];
global.playerInventory[INVENTORY.MATERIAL] = [global.playerInventoryMaterial,sIconMaterial];
global.playerInventory[INVENTORY.GADGET] = [[],-1];
global.playerInventory[INVENTORY.QUEST] = [[],-1];
global.playerInventory[INVENTORY.PRECIOUS] = [[],-1];
global.playerInventory[INVENTORY.FURNISHING] = [[],-1];
global.stamina		= 100;

global.keyUp = ord("Z");
global.keyLeft = ord("Q") || JoystickCheckAngle() == 180;
global.keyDown = ord("S") || JoystickCheckAngle() == 270;
global.keyRight = ord("D") || JoystickCheckAngle() == 0;

LoadSettings();

global.iLifted		= noone;
global.iCamera		= instance_create_layer(0, 0, layer, oCamera);
global.iUI			= instance_create_layer(0, 0, layer, oUI);

surface_resize(application_surface, RESOLUTION_W, RESOLUTION_H);

audio_group_load(Musique);
audio_group_load(SFX);

room_goto(ROOM_START);