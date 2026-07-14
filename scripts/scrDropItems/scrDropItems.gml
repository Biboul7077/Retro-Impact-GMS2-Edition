// @desc DropItems(_x, _y, [items])
/// @arg _x
/// @arg _y
/// @arg [items] array of items to drop

function DropItems(_x, _y, _items)
{
	var _itemsNumber = array_length(_items);
	
	if _itemsNumber > 1
	{
		var _anglePerItem = 360/_itemsNumber;
		var _angle = random(360);
		for (var i = 0; i < _itemsNumber; ++i)
		{
		    with (instance_create_layer(_x, _y, "Instances", _items[i]))
			{
			    direction = _angle;
				spd = 0.75 + (_itemsNumber * 0.1) + random(0.1);
			}
			_angle += _anglePerItem;
		}
	}
	else instance_create_layer(_x, _y, "Instances", _items[0]);
}