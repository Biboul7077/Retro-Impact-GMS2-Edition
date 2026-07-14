function Menu(_x,_y,_options,_description = -1,_width = undefined,_height = undefined)
{
	with instance_create_depth(_x,_y,-99999,oMenu)
	{
		options = _options;
		description = _description;
		var _optionsCount = array_length(_options);
		visibleOptionsMax = _optionsCount;
		
		xmargin = 10;
		ymargin = 8;
		draw_set_font(fnM5x7);
		heightLine = 12;
		
		//Auto Width
		if _width == undefined
		{
			width = 1;
			if description != -1 width = max(width,  string_width(_description));
			for (var i = 0; i < _optionsCount; ++i)
			{
			    width = max(width, string_width(options[i][0]));
			}
			widthFull = width + xmargin * 2;
		} else widthFull = _width;
		
		//Auto Height
		if _height == undefined
		{
			height = heightLine * (_optionsCount + (description!=-1))
			heightFull = height + ymargin * 2;
		}
		else
		{
			heightFull = _height;
			//Scroling ?
			if heightLine * (_optionsCount + (description!=-1)) > _height - ymargin*2
			{
				scrolling = true;
				visibleOptionsMax = (height - ymargin * 2) div heightLine
			}
		}
	}
}

function SubMenu (_options)
{
	optionsAbove[subMenuLevel] = options;
	subMenuLevel++;
	options = _options;
	hover = 0;
}

function MenuGoBack()
{
	subMenuLevel--;
	options = optionsAbove[subMenuLevel];
	hover = 0;
}

function MenuSelectAction(_user, _action)
{
	with oMenu active = false;
	with oBattle
	{
		if _action.targetRequired
		{
			with cursor
			{
				active = true;
				activeAction = _action;
				targetAll = _action.targetAll;
				if targetAll == MODE.VARIES targetAll = true;
				activeUser = _user;
				
				if _action.targetEnemyByDefault
				{
					targetIndex = 0;
					targetSide = oBattle.enemyUnits;
					activeTarget = oBattle.enemyUnits[targetIndex];
				}
				else
				{
					targetSide = oBattle.partyUnits;
					activeTarget = activeUser;
					var _findSeld = function(_element)
					{
						return (_element == activeTarget)
					}
					targetIndex = array_find_index(oBattle.partyUnits, _findSeld)
				}
			}
		}
		else
		{
			BeginAction(_user, _action, -1);
			with oMenu instance_destroy();
		}
	}
}