if titleVisible > 0
{
	draw_sprite(sTitle,0,0, - RESOLUTION_H + titleVisible * RESOLUTION_H);
	
	draw_set_alpha(titleVisible * sin(get_timer() * 0.000001 * pi));
	draw_sprite(sTitle,1,0,0);
	draw_set_alpha(1.0);
}

if slotsVisible > 0
{
	draw_set_alpha(slotsVisible);
	for (var _slot = 0; _slot <= 2; _slot++)
	{
	    var _y = 16 + _slot*48;
		var _x = 224;
		var _img = 3;
		if slotSelected == _slot _img = 4;
		draw_sprite_stretched(sTextbox, _img,_x,_y,376 - _x,48);
		if slotSelected == _slot draw_sprite(sMenuPlayer, 0, _x - 8, _y - 8)
		
		draw_set_font(fntText);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
		draw_set_colour(c_white);
		if slotData[_slot] == -1
		{
			draw_text(_x + 8, _y + 8, "Start New Journey");
		}
		else
		{
			draw_text(_x + 8, _y + 8, RoomToAreaName(slotData[_slot].room));
			draw_text(_x + 8, _y + 24, $"AR: {slotData[_slot].adventureRank}");
			draw_text(_x + 80, _y + 24, $"World LV: {slotData[_slot].worldLevel}");
		}
	}
	draw_set_alpha(1.0);
}