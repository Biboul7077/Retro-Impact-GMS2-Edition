// Inherit the parent event
event_inherited();

// Intrinsic variables
state = ENEMYSTATE.IDLE;
stateTarget = state;
statePrevious = state;
stateWait = 0;
stateWaitDuration = 0;
hSpeed = 0;
vSpeed = 0;
xTo = xstart;
yTo = ystart;
dir = 0;
timePassed = 0;
waitDuration = 60;
wait = 0;
aggroCheck = 0;
aggroCheckDuration = 0;

// Enemy Scripts
enemyScript[ENEMYSTATE.IDLE] = -1;
enemyScript[ENEMYSTATE.WANDER] = -1;
enemyScript[ENEMYSTATE.CHASE] = -1;
enemyScript[ENEMYSTATE.ATTACK] = -1;
enemyScript[ENEMYSTATE.HURT] = -1;
enemyScript[ENEMYSTATE.DIE] = -1;
enemyScript[ENEMYSTATE.WAIT] = EnemyWait;

// Combat Stat
CalcStatsEntity(enemyID, enemyLevel, enemyScaleType);
//DropsEntity(enemyID);
affectedElement = -1