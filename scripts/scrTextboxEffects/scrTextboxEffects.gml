function SetColorText(_start, _end, _col1, _col2, _col3, _col4 )
{
	for (var c = _start; c < _end; c++)
	{
		col1[c, pageNumber - 1] = _col1;
		col2[c, pageNumber - 1] = _col2;
		col3[c, pageNumber - 1] = _col3;
		col4[c, pageNumber - 1] = _col4;
	}
}

function SetFloatText(_start, _end)
{
	for (var c= _start; c < _end; c++)
	{
		float_text[c, pageNumber - 1] = true;
	}
}

function SetShakeText(_start, _end)
{
	for (var c= _start; c < _end; c++)
	{
		shake_text[c, pageNumber - 1] = true;
	}
}

function SetCensoredText(_start, _end)
{
	for (var c= _start; c < _end; c++)
	{
		censored_text[c, pageNumber - 1] = true;
	}
}