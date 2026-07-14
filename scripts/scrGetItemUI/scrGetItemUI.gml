function ShowGettingItem(_sprite,_item,_rarity)
{
	var _resultX = x + RESOLUTION_W;
	var _resultY = y + RESOLUTION_H/2 - 16;
	var _buttonX = x + RESOLUTION_W/2;
	var _buttonY = y + RESOLUTION_H/2 + 80;
	draw_set_alpha(alphaShowingResult)
	draw_set_color(c_dkgrey);
	draw_rectangle(x,_resultY,_resultX,_resultY+32,false);
	draw_sprite(sIconFrame,_rarity,x + RESOLUTION_W/2 - 8, y + RESOLUTION_H/2 - 8);
	draw_sprite(_sprite,_item,x + RESOLUTION_W/2 - 8, y + RESOLUTION_H/2 - 8);
	if alphaShowingResult >= 1.0
	{
		draw_sprite_stretched(sButton,0,_buttonX - 116/2,_buttonY - 16/2,116,16);
		draw_set_colour(0x59443D);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_text(_buttonX,_buttonY,"Get Item");
		if _buttonX-58 <= mouse_x && mouse_x <= _buttonX+58
		{
			if _buttonY-8 <= mouse_y && mouse_y <= _buttonY+8
			{
				if mouse_check_button_pressed(mb_left)
				{
					alphaShowingResult = 0;
					isShowingResult = false;
				}
			}
		}
		if InputPressed(INPUT_VERB.ACCEPT)
		{
			alphaShowingResult = 0;
			isShowingResult = false;
		}
	}
}