function SpawnEnemies(_x, _y, _enemies, _length)
{
	var _enemiesNumber = array_length(_enemies);
	
	if _enemiesNumber > 1
	{
		var _anglePerItem = 360/_enemiesNumber;
		var _angle = random(360);
		for (var i = 0; i < _enemiesNumber; ++i)
		{
			var _xSpawn = _x + lengthdir_x(_length,_angle);
			var _ySpawn = _y + lengthdir_y(_length,_angle);
			
		    instance_create_layer(_xSpawn, _ySpawn, "Instances", _enemies[i])
			_angle += _anglePerItem;
		}
	}
	else instance_create_layer(_x, _y, "Instances", _enemies[0]);
}
