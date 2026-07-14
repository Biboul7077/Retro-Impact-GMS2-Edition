if type = TRANS_TYPE.SLIDE
{
	if leading == OUT
	{
		draw_set_colour(c_ltgray);
		draw_rectangle(0,0,width,height,false);
		draw_set_colour(c_gray);
		draw_rectangle(0,0,width*percent,height,false);
		draw_sprite(sTransition,0,0,0);
	} else {
		draw_set_alpha(percent);
		draw_rectangle(0,0,width,height,false);
		draw_sprite(sTransition,0,0,0);
	}
}

if type == TRANS_TYPE.FADE
{
	draw_set_alpha(percent);
	draw_set_colour(c_black);
	draw_rectangle(0,0,width,height,false);
}

draw_set_alpha(1);