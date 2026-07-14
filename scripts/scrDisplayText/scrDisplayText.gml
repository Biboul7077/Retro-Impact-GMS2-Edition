function DisplayText(_obj, _val, _size = 1, _color = c_white) {
	if instance_exists(_obj) {
		var _xDiff = irandom_range(-24,24);
		var _yDiff = irandom_range(-24,24);
		
		with instance_create_layer(_obj.x + _xDiff, _obj.y + _yDiff, "Instances", oTextDisplay)
		{
			value = _val;
			size = _size;
			color = _color;
			depth = -999;
		}
	}
}