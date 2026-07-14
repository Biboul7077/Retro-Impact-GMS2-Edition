function StartCooking()
{
	instance_create_depth
	(
		camera_get_view_x(view_camera[0]),
		camera_get_view_y(view_camera[0]),
		-9999,
		oCooking
	);
}

function RecipeFindIndex(_recipe,_array)
{
	var _index = -1
	var _arrayLen = array_length(_array);
	
	for (var i = 0; i < _arrayLen; ++i)
	{
	    if _recipe.name == _array[i].name
		{
			_index = i;
			break;
		}
	}
	return _index
}

function ConsumeIngredients(_recipe)
{
	for (var i = 0; i < array_length(_recipe.ingredients); i++)
	{
		global.playerInventoryMaterial[_recipe.ingredients[i]].amount --;
	}
}

function Cook(_res)
{
	var _recipe = global.playerInventoryFood[_res];
		
	global.playerInventoryFood[_res].amount ++;
}

function CheckIngredients(_ingredients)
{
    var _counts = array_create(array_length(global.playerInventoryMaterial), 0);

    for (var i = 0; i < array_length(_ingredients); i++)
    {
        var mat = _ingredients[i];
        _counts[mat] += 1;
    }

    for (var i = 0; i < array_length(_counts); i++)
    {
        if (_counts[i] > 0)
        {
            if (global.playerInventoryMaterial[i].amount < _counts[i])
            {
                return false;
            }
        }
    }

    return true;
}