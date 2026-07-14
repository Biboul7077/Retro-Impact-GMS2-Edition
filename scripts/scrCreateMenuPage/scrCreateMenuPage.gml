function CreateMenuPage()
{
	var _arg;
	for (var i = 0; i < argument_count; ++i) {
	    _arg[i] = argument[i]
	}
	
	var _dsGridId = ds_grid_create(5, argument_count)
	for (var i = 0; i < argument_count; ++i) {
	    var _array = _arg[i];
		var _arrayLen = array_length(_array);
		
		for (var j = 0; j < _arrayLen; ++j) {
		    _dsGridId[# j, i] = _array[j];
		}
	}
	
	return _dsGridId;
}
