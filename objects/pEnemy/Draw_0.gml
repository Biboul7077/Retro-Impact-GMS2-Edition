// Inherit the parent event
event_inherited();

var _healthbarX = x - 8;
var _healthbarY = y + 4;
var _healthbarRatio = entityHP / entityHPMax
draw_set_alpha(1.0)
draw_set_colour(c_black);
draw_rectangle(_healthbarX,_healthbarY,_healthbarX+16,_healthbarY+1,false);
draw_set_color(c_red)
draw_rectangle(_healthbarX,_healthbarY,_healthbarX+(16*_healthbarRatio),_healthbarY+1,false);

if affectedElement != -1
{
	var _iconElementX = x - 13;
	var _iconElementY = y + 2;
	draw_sprite(sElement,affectedElement - 1,_iconElementX,_iconElementY)
}