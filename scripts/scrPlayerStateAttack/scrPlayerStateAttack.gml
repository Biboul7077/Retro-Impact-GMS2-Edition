function PlayerStateAttack()
{
	script_execute(attackState);
}

function AttackForeignIronwing()
{
	var _ability = 0.445;
	var _baseDMG = ATK * _ability;
	if sprite_index != sBiboulAttack
	{
		sprite_index = sBiboulAttack;
		localFrame = 0;
		image_index = 0;
		
		if !ds_exists(hitByAttack, ds_type_list) hitByAttack = ds_list_create();
		ds_list_clear(hitByAttack);
	}
	
	CalcAttack(sHitboxSword, _baseDMG);
	
	PlayerAnimateSprite();
	
	if animationEnd
	{
		state = PlayerStateFree;
		animationEnd = false;
	}
}

function AttackPalmVortex()
{
	
}

function AttackGustSurge()
{
	
}

function AttackBiboulNormal()
{
	var _ability = 0.445;
	var _baseDMG = ATK * _ability;
	if sprite_index != sBiboulAttack
	{
		sprite_index = sBiboulAttack;
		localFrame = 0;
		image_index = 0;
		
		if !ds_exists(hitByAttack, ds_type_list) hitByAttack = ds_list_create();
		ds_list_clear(hitByAttack);
	}
	
	CalcAttack(sHitboxSword, _baseDMG);
	
	PlayerAnimateSprite();
	
	if animationEnd
	{
		state = PlayerStateFree;
		animationEnd = false;
	}
}

function AttackBiboulSkill()
{
	var _ability = 0.445;
	var _baseDMG = ATK * _ability;
	if sprite_index != sBiboulAttack
	{
		sprite_index = sBiboulAttack;
		localFrame = 0;
		image_index = 0;
		
		if !ds_exists(hitByAttack, ds_type_list) hitByAttack = ds_list_create();
		ds_list_clear(hitByAttack);
	}
	
	CalcAttack(sHitboxSword, _baseDMG, ELEMENT.CRYO);
	
	PlayerAnimateSprite();
	
	if animationEnd
	{
		state = PlayerStateFree;
		animationEnd = false;
	}
}

function AttackBiboulBurst()
{
	
}

function CalcAttack(_mask, _damage, _element = ELEMENT.PHYSICAL)
{
	mask_index = _mask
	var _hitByAttackNow = ds_list_create();
	var _hits = instance_place_list(x,y,pEntity,_hitByAttackNow,false);
	
	if _hits > 0
	{
		for (var i = 0; i < _hits; ++i) {
		    var _hitID = _hitByAttackNow[|i];
			if ds_list_find_index(hitByAttack, _hitID) == -1
			{
				ds_list_add(hitByAttack, _hitID);
				with _hitID
				{
					if object_is_ancestor(object_index, pEnemy)
					{
						HurtEnemy(id, _damage, other.id, 10);
					}
					else if entityHitScript != -1 script_execute(entityHitScript);
				}
			}
		}
	}
	
	ds_list_destroy(_hitByAttackNow);
}

function HurtEnemy(_enemy, _damage, _source, _knockback, _element = ELEMENT.PHYSICAL)
{
	
	with _enemy
	{
		if state != ENEMYSTATE.DIE
		{
			var _DEF = _enemy.enemyDEF;
			var _levelSource = 1
			var _reductionDMG = 1 - (_DEF / (_DEF + 5*_levelSource + 500));
			var _amplifyingMultiplier = CheckReaction(_enemy.affectedElement, _element, _source, _enemy)
			_damage = -round(_damage * _reductionDMG * _enemy.res[_element] * _amplifyingMultiplier)
			BattleChangeHP(_enemy,_damage, _element)
			flash = 1;
			
			if entityHP <= 0
			{
				state = ENEMYSTATE.DIE;
			}
			else 
			{
				if state != ENEMYSTATE.HURT statePrevious = state;
				state = ENEMYSTATE.HURT;
			}
			
			image_index = 0;
			if _knockback != 0
			{
				var _knockDir = point_direction(x,y,_source.x,_source.y);
				xTo = x - lengthdir_x(_knockback, _knockDir);
				yTo = y - lengthdir_y(_knockback, _knockDir);
			}
		}
	}
}

function CheckReaction(_firstElement, _secondElement = ELEMENT.PHYSICAL, _user, _target)
{
	var _amplifyingMultiplier = 1;
	if _firstElement != -1
	{
		var _funcReaction = global.arrayReaction[_firstElement][_secondElement] 
		if _funcReaction != -1
		{
			_amplifyingMultiplier = script_execute(_funcReaction,_user,_target)
		}
		if _firstElement != _secondElement
		{
			_target.affectedElement = -1;
		}
	} else {
		if _secondElement != ELEMENT.PHYSICAL && _secondElement != ELEMENT.GEO
		{
			_target.affectedElement = _secondElement;
		}
	}
	
	return _amplifyingMultiplier;
}