var _moneyX, _moneyY;
var _minimapX, _minimapY;
var _str = string(global.playerMoney);

draw_set_colour(c_white);

if oPlayer.state != PlayerStateLocked || instance_exists(oTransition)
{
	_moneyX = 48;
	_moneyY = 24;
	draw_sprite(sCoinUI, 0, _moneyX, _moneyY);

	draw_set_colour(c_black);
	draw_set_font(fntText);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);

	_moneyX += sprite_get_width(sCoinUI) + 4;
	_moneyY = 27;
	draw_text(_moneyX + 1, _moneyY, _str);
	draw_text(_moneyX - 1, _moneyY, _str);
	draw_text(_moneyX, _moneyY + 1, _str);
	draw_text(_moneyX, _moneyY - 1, _str);
	draw_set_colour(c_white);
	draw_text(_moneyX, _moneyY, _str);
	
	_minimapX = 8;
	_minimapY = 8;
	h = room_height/TILE_SIZE;
	w = room_width/TILE_SIZE;
	
	var view_size = 32;
	var half = view_size * 0.5;

	// Position du joueur sur la minimap
	var mx = oPlayer.x / TILE_SIZE;
	var my = oPlayer.y / TILE_SIZE;

	// Rectangle centré
	var sx = mx - half;
	var sy = my - half;

	// Clamp aux limites de la surface
	sx = clamp(sx, 0, w - view_size);
	sy = clamp(sy, 0, h - view_size);
	
	RefreshMapBG();
	draw_surface_part(surfMinimapBg,sx,sy,view_size,view_size,x,y);
	surface_free(surfMinimapBg)
	draw_sprite(sMinimapBorder,0,x,y);
	
	surfMinimapEntities = surface_create(w,h);
	surface_set_target(surfMinimapEntities);
		draw_clear_alpha(c_black,0.0);
		with pEnemy
		{
			if entityOnMinimap == true draw_sprite_ext(
				sPixel,
				0,
				(x/TILE_SIZE),
				(y/TILE_SIZE),
				1.0,
				1.0,
				0.0,
				c_red,
				1.0
				);
		}
		with oShopkeeper
		{
			draw_sprite_ext(
				sMinimapMarker,
				1,
				(x/TILE_SIZE),
				(y/TILE_SIZE),
				1.0,
				1.0,
				0.0,
				c_white,
				1.0
				);
		}
		with oStatueOfSeven
		{
			draw_sprite_ext(
				sMinimapMarker,
				2,
				(x/TILE_SIZE),
				(y/TILE_SIZE),
				1.0,
				1.0,
				0.0,
				c_white,
				1.0
				);
		}
		with oPlayer
		{
			draw_sprite_ext(
				sPlayerMinimap,
				CARDINAL_DIR,
				(x/TILE_SIZE),
				(y/TILE_SIZE),
				1.0,
				1.0,
				0.0,
				c_white,
				1.0
				);
		}
	surface_reset_target();
	draw_surface_part(surfMinimapEntities,sx,sy,view_size,view_size,x,y);
	surface_free(surfMinimapEntities);
	draw_sprite(sMinimapBorder,0,x,y);
	
	if keyboard_check(vk_tab)
	{
		var _inventorySwitchLeft = keyboard_check_pressed(ord("A")) || gamepad_button_check_pressed(0, gp_shoulderl);
		var _inventorySwitchRight = keyboard_check_pressed(ord("E")) || gamepad_button_check_pressed(0, gp_shoulderr);
		var _inventoryX = 48;
		var _inventoryY = 48;
		
		var _inventorySection = global.playerInventory[inventory];
		var _arrayItem = _inventorySection[0];
		var _lenItem = array_length(_arrayItem);
		var _itemCount = 0;
		draw_set_alpha(0.5);
		draw_set_color(c_black);
		draw_roundrect(32,18,352,198,false);
		
		draw_set_alpha(1);
		draw_set_colour(c_white);
		inventory = clamp(inventory + _inventorySwitchRight-_inventorySwitchLeft, 0, 7);
		draw_sprite(sIconInventoryCategory,inventory,RESOLUTION_W/2,18)
		for (var i = 0; i < _lenItem; ++i)
		{
			var _item = _arrayItem[i]
		    if _item.amount > 0
			{
				draw_sprite(sIconFrame,_item.rarity,_inventoryX,_inventoryY);
				draw_sprite(_inventorySection[1],i,_inventoryX,_inventoryY);
				draw_text(_inventoryX,_inventoryY,$"{_item.amount}");
				if (_itemCount+1) mod 9 == 0
				{
					_inventoryY += 20;
					_inventoryX = 48;
				}
				else _inventoryX += 20;
				_itemCount +=1;
			}
		}
	}
}

if global.gamePaused
{
	draw_set_color(c_black);
	draw_set_alpha(0.75);
	draw_rectangle(0,0,RESOLUTION_W,RESOLUTION_H,false);
	draw_set_alpha(1.0);
	draw_set_colour(c_white);
	draw_set_font(fntText);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	
	var _dsGrid = menuPages[page];
	var _dsHeight = ds_grid_height(_dsGrid);
	if page = 0
	{
		draw_text(RESOLUTION_W * 0.5, RESOLUTION_H *0.5, "... GAME PAUSED ...");
		for (var i = 0; i < _dsHeight; ++i)
		{
			var _print = "";
			if i == menuOptions[page]
			{
				_print += "> " + _dsGrid[# 0, i] + " <"
			}
			else
			{
				_print += _dsGrid[# 0, i];
				draw_set_alpha(0.7);
			}
			
			draw_text(RESOLUTION_W * 0.5, RESOLUTION_H *0.5 + 18 + (i * 12), _print);
			draw_set_alpha(1.0);
		}
	}
	else
	{
		var _yBuffer = 16;
		var _xBuffer = 16;
		var _yStart = (RESOLUTION_H*0.5) - (((_dsHeight-1)/2) * _yBuffer);
		var _xStart = RESOLUTION_W*0.5;
		draw_text(_xStart, _yStart - 32, "... GAME PAUSED ...");
		draw_set_valign(fa_middle);
		draw_set_halign(fa_right);
		
		var ltx = _xStart - _xBuffer;
		var lty;
		
		for (var i = 0; i < _dsHeight; ++i) {
			var _print = "";
			if i == menuOptions[page]
			{
				_print += "> " + _dsGrid[# 0, i]
			}
			else
			{
				_print += _dsGrid[# 0, i];
				draw_set_alpha(0.7);
			}
			
			lty = _yStart + (i*_yBuffer);
			draw_text(ltx, lty, _print);
			draw_set_alpha(1.0);
		}
		
		draw_line(_xStart, _yStart - _yBuffer/2, _xStart, lty + _yBuffer/2);
		
		draw_set_halign(fa_left);
		
		var rtx = _xStart + _xBuffer;
		var rty;
		
		for (var i = 0; i < _dsHeight; ++i)
		{
			rty = _yStart + i*_yBuffer;
			var _currentVal = _dsGrid[# 3, i];
			var _currentArray = _dsGrid[# 4, i];
			switch _dsGrid[# 1, i] 
			{
				case MENU_ELEMENT_TYPE.SHIFT:
					var _leftShift = "<< ";
					var _rightShift = " >>";
					
					if _currentVal == 0 _leftShift = "";
					if _currentVal == array_length(_currentArray)-1 _rightShift = "";
					
					draw_text(rtx, rty, _leftShift+_currentArray[_currentVal]+_rightShift);
					break;
					
				case MENU_ELEMENT_TYPE.SLIDER:
					var _len = 64;
					var _circlePos = (_currentVal - _currentArray[0]) / (_currentArray[1] - _currentArray[0]);
					
					draw_line_width(rtx, rty, rtx + _len, rty, 2);
					draw_circle(rtx + (_len * _circlePos), rty, 4, false);
					draw_text(rtx + (_len * 1.2), rty, string(floor(_circlePos*100))+"%")
					break;
				
				case MENU_ELEMENT_TYPE.TOGGLE:
					var _alpha = 0.7;
				
					if _currentVal == 0
					{
						draw_text_colour(rtx, rty, "ON", c_white, c_white, c_white, c_white, 1);
						draw_text_colour(rtx + 32, rty, "OFF", c_white, c_white, c_white, c_white, _alpha);
					} else {
						draw_text_colour(rtx, rty, "ON", c_white, c_white, c_white, c_white, _alpha);
						draw_text_colour(rtx + 32, rty, "OFF", c_white, c_white, c_white, c_white, 1);
					}
					break;
				
				case MENU_ELEMENT_TYPE.INPUT:
					var _bindingIcon = InputIconGet(_currentVal);
					
					if typeof(_bindingIcon) == "string"
					{
						draw_text(rtx, rty, _bindingIcon);
					} else {
						draw_sprite(_bindingIcon, 0, rtx, rty);
					}
					break;
			}
		}
		draw_set_valign(fa_top);
	}
}