enum TALENTS
{
	NORMAL_ATTACK,
	SKILL,
	BURST
}

//Action Library
global.playerInventoryWeapon = [
	{name:"Dull Blade", strength: 23},
	{name:"Waster Greatsword", strength: 23}
];

global.actionLibrary = 
{
	ironwing:
	{
		name : "Foreign Ironwing",
		element: ELEMENT.PHYSICAL,
		description : "{0} strike {1} times!",
		subMenu : -1,
		combo : [3,5],
		soundEffect : sndSlash,
		targetRequired : true,
		targetEnemyByDefault : true,
		targetAll : MODE.NEVER,
		userAnimation : "attack",
		effectSprite : sAttackSlash,
		effectOnTarget : MODE.ALWAYS,
		func : function(_user, _targets,_iteration)
		{
			var _ability = [0.445,0.434,0.530,0.583,0.708];
			var _isCrit = random(1) <= _user.criticalRate;
			var _multCrit = _isCrit ? _user.criticalDamage : 1;
			var _multDEF = 1 - ((_user.lv + 100) / (_targets[0].lv + 100 + _user.lv + 100))
			var _multRES = _targets[0].res[element]
			var _damage = round(_ability[_iteration]*_user.strength*_multDEF*_multRES*_multCrit);
			BattleChangeHP(_targets[0], -_damage, 0, _isCrit);
		}
	},
	palmvortex:
	{
		name : "Palm Vortex",
		element: ELEMENT.ANEMO,
		description : "{0} form a vortex in their palm",
		subMenu : -1,
		combo : -1,
		soundEffect : sndSlash,
		targetRequired : true,
		targetEnemyByDefault : true,
		targetAll : MODE.ALWAYS,
		userAnimation : "attack",
		effectSprite : sAttackSlash,
		effectOnTarget : MODE.ALWAYS,
		func : function(_user, _targets,_iteration)
		{
			for (var i = 0; i < array_length(_targets); ++i) {
				var _ability = 1.76;
				var _isCrit = random(1) <= _user.criticalRate;
				var _multCrit = _isCrit ? _user.criticalDamage : 1;
				var _multDEF = 1 - ((_user.lv + 100) / (_targets[i].lv + 100 + _user.lv + 100))
				var _multRES = _targets[i].res[element]
				var _damage = round(_ability*_user.strength*_multDEF*_multRES*_multCrit);
				BattleChangeMP(_user, 5)
				BattleChangeHP(_targets[i], -_damage, 0, _isCrit);
			}
		}
	},
	sharpshooter:
	{
		name : "Sharpshooter",
		element: ELEMENT.PHYSICAL,
		description : "{0} shots 5 times!",
		subMenu : -1,
		targetRequired : true,
		targetEnemyByDefault : true,
		targetAll : MODE.NEVER,
		userAnimation : "attack",
		effectSprite : sAttackBonk,
		effectOnTarget : MODE.ALWAYS,
		func : function(_user, _targets)
		{
			var _ability = 0.3612;
			var _multDEF = 1 - ((_user.lv + 100) / (_targets[0].lv + 100 + _user.lv + 100))
			var _multRES = _targets[0].res[element]
			var _damage = round(_ability*_user.strength*_multDEF*_multRES);
			BattleChangeHP(_targets[0], -_damage, 0)
		}
	},
	aimedshot:
	{
		name : "Aimed Shot",
		description : "{0} shots a flaming arrow!",
		subMenu : -1,
		mpCost: 4,
		targetRequired : true,
		targetEnemyByDefault : true,
		targetAll : MODE.NEVER,
		combo : -1,
		userAnimation : "attack",
		effectSprite : sAttackFire,
		effectOnTarget : MODE.ALWAYS,
		func : function(_user, _targets)
		{
			var _multCrit = (random(1) <= _user.criticalRate) ? _user.criticalDamage : 1;
			var _ability = 1.24;
			var _multDEF = 1 - ((_user.lv + 100) / (_targets[0].lv + 100 + _user.lv + 100))
			var _damage = round(_ability*_user.strength*_multDEF);
			BattleChangeHP(_targets[0], -_damage, 0)
		}
	}
}

enum MODE
{
	NEVER,
	ALWAYS,
	VARIES
}

global.playableChar = [
	{
		name: "Lumine",
		unlocked: true,
		lv: 1, //sauvegarder
		xp: 0, //sauvgarder
		baseStats: [912,18,57],
		sprites : { idle: sLumineIdle, dodge: sBiboulDodge, run: sLumineRun},
		talents : [AttackForeignIronwing,AttackPalmVortex,AttackGustSurge],
		weapon : global.playerInventoryWeapon[0] //a sauvegarder
	},
	{
		name: "Biboul",
		unlocked: true,
		lv: 1, //sauvegarder
		xp: 0, //sauvgarder
		baseStats: [912,24,57],
		sprites : { idle: sLumineIdle, dodge: sBiboulDodge, run: sLumineRun},
		talents : [AttackBiboulNormal,AttackBiboulSkill,AttackBiboulBurst],
		weapon : global.playerInventoryWeapon[1] //a sauvegarder
	}
]

//Party data
function CalcLevelMult(_lv) {return (100 + 9 * _lv)/109}
global.party = 
[
	global.playableChar[0]
];

function CalcStatsParty(_char)
{
	var _charData = global.playableChar[_char];
	var _levelMultiplier = CalcLevelMult(_charData.lv)
	sprIdle = _charData.sprites.idle;
	sprDodge = _charData.sprites.dodge;
	sprWalk = _charData.sprites.run;
	attackScript = _charData.talents;
	HPmax = _charData.baseStats[0]*_levelMultiplier;
	HP = HPmax;
	ATK = _charData.baseStats[1]*_levelMultiplier + _charData.weapon.strength;
	DEF = _charData.baseStats[2]*_levelMultiplier;
}

//Enemy Data

function CalcStatsEntity(_enemy,_enemyLevel,_enemyScaleType)
{
	var _enemyScale_Multiplier = ENEMYSTATS_SCALING[_enemyScaleType][_enemyLevel-1];
	entityHPMax = _enemy.hpMax * _enemyScale_Multiplier[ENEMYSCALE.HP];
	entityHP = entityHPMax;
	enemyATK = _enemy.strength * _enemyScale_Multiplier[ENEMYSCALE.ATK];
	enemyDEF = _enemy.defense * (1 + 0.01 * _enemyLevel);
	res = _enemy.res;
}

//function DropsEntity(_enemy)
//{
//	var _loot = random(1);
//	if _loot <= _enemy.item[1] array_push(entityDropList,_enemy.item[0]);
//}

global.enemies =
{
	anemoslime:
	{
		name: "Anemo Slime",
		hpMax: 10.8672,
		strength: 15.072,
		defense: 500,
		res: [0.9,0.9,0.9,0.9,0.9,0.9,0.0,0.9],
		xpValue : 10,
		moraValue : [14,21],
		item : [oSlimeCondensate,0.2690]
	},
	hydroslime:
	{
		name: "Hydro Slime",
		hpMax: 10.8672,
		strength: 7.536,
		defense: 500,
		res: [0.9,0.9,0.0,0.9,0.9,0.9,0.9,0.9],
		xpValue : 10,
		moraValue : [14,21],
		item : [oSlimeCondensate,0.2690]
	},
	pyroslime: 
	{
		name: "Pyro Slime",
		hpMax: 10.8672,
		strength: 7.536,
		defense: 500,
		res: [0.9,0.0,0.9,0.9,0.9,0.9,0.9,0.9],
		xpValue : 10,
		moraValue : [14,21],
		item : [CHARACTERS.SLIME_CONDENSATE,0.2690]
	}
}