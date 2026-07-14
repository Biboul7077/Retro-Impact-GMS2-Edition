//STATE MACHINE
state			= PlayerStateFree;
attackState		= -1;
lastState		= state;
hitByAttack		= -1;
animationEnd	= false;

//MOVEMENTS
collisionMap = layer_tilemap_get_id( layer_get_id("Col"));
inWater				= 0;

image_speed			=	0;
hSpeed				=	0;
vSpeed				=	0;
speedWalk			=	2.0;
speedDodge			=	3.0;
speedBonk			=	1.5;
speedHook			=	3.0;

distanceDodge		=	52;
distanceBonk		=	40;
distanceBonkHeight	=	12;
distanceHook		=	88;
z					=	0;

//SPRITE SHEET
currentChar = PLAYABLE_CHARACTER.BIBOUL;
sprIdle		= sBiboulDodge;
sprDodge	= sLuluIdle;
sprWalk		= sLumineIdle;
attackScript= [-1,-1,-1];
CalcStatsParty(currentChar);
animationEndScript = -1;
localFrame	= 0;

if global.targetX != -1
{
	x = global.targetX;
	y = global.targetY;
	direction = global.targetDir
}