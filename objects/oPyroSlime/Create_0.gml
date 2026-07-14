// Inherit the parent event
event_inherited();

state = ENEMYSTATE.WANDER;

// Enemy sprite
sprMove = sBaseSlime;
sprAttack = sBaseSlimeAttack;
sprDie = sBaseSlimeDie;
sprHurt = sBaseSlimeHurt;

// Enemy Scripts
enemyScript[ENEMYSTATE.WANDER] = BlobWander;
enemyScript[ENEMYSTATE.CHASE] = BlobChase;
enemyScript[ENEMYSTATE.ATTACK] = BlobAttack;
enemyScript[ENEMYSTATE.HURT] = BlobHurt;
enemyScript[ENEMYSTATE.DIE] = PyroBlobDie;

affectedElement = ELEMENT.PYRO;