//Draw Background Art
draw_set_alpha(0.5)
draw_set_colour(c_black)
draw_rectangle(x,y,x+RESOLUTION_W,y+RESOLUTION_H,false)

draw_set_alpha(1.0);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_sprite(battleBackground,0,x+RESOLUTION_W/2,y+RESOLUTION_H/2);

//Draw Units In Depths Order
draw_set_alpha(1.0);
draw_set_colour(c_white);
var _unitWithCurrentTurn = unitTurnOrder[turn].id;
for (var i = 0; i < array_length(unitRenderOrder); i++)
{
    with unitRenderOrder[i]
	{
		draw_self();
	}
}

//Draw UI Boxes
draw_sprite_stretched(sBox, 0,x+107,y+138,245,60);
draw_sprite_stretched(sBox, 0,x+32,y+138,74,60);

//Positions
#macro COLUMN_ENEMY 47
#macro COLUMN_NAME 122
#macro COLUMN_HP 192
#macro COLUMN_MP 252

//Draw headings
draw_set_font(fnM3x6);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_gray);
draw_text(x+COLUMN_ENEMY, y+138,"ENEMY");
draw_text(x+COLUMN_NAME, y+138,"NAME");
draw_text(x+COLUMN_HP, y+138,"HP");
draw_text(x+COLUMN_MP, y+138,"MP");

//Draw Enemy Names
draw_set_font(fnOpenSansPX);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
var _drawLimit = 3;
var _drawn = 0;
for (var i = 0; i < array_length(enemyUnits) && _drawn < _drawLimit; i++)
{
    var _char = enemyUnits[i];
	if _char.hp > 0
	{
		_drawn++;
		draw_set_color(c_white);
		if _char.id == _unitWithCurrentTurn draw_set_colour(c_yellow);
		draw_text(x+COLUMN_ENEMY,y+148+(i*12),_char.name);
	}
}

for (var i = 0; i < array_length(partyUnits); ++i)
{
	draw_set_halign(fa_left);
	draw_set_color(c_white);
    var _char = partyUnits[i];
	if _char.id == _unitWithCurrentTurn draw_set_color(c_yellow);
	if _char.hp <= 0 draw_set_color(c_red);
	draw_text(x+COLUMN_NAME,y+148+(i*12),_char.name);
	draw_set_halign(fa_right);
	
	draw_set_color(c_white);
	if _char.hp < _char.hpMax*0.5 draw_set_color(c_orange);
	if _char.hp <= 0 draw_set_color(c_red);
	draw_text(x+COLUMN_HP+50,y+148+(i*12),$"{_char.hp}/{_char.hpMax}");
	
	draw_set_color(c_white);
	if _char.mp < _char.mpMax*0.5 draw_set_color(c_orange);
	if _char.mp <= 0 draw_set_color(c_red);
	draw_text(x+COLUMN_MP+50,y+148+(i*12),$"{_char.mp}/{_char.mpMax}");
}

if cursor.active
{
	with cursor
	{
		if activeTarget != noone
		{
			if !is_array(activeTarget)
			{
				draw_sprite(sPointer, 0, activeTarget.x, activeTarget.y);
			}
			else
			{
				draw_set_alpha(sin(get_timer()/50000)+1);
				for (var i = 0; i < array_length(activeTarget); ++i)
				{
				    draw_sprite(sPointer, 0, activeTarget[i].x, activeTarget[i].y);
				}
				draw_set_alpha(1.0);
			}
		}
	}
}

if battleText != ""
{
	var _w = string_width(battleText)+20;
	var _h = string_height(battleText)+10;
	draw_sprite_stretched(sBox,0,x+192-_w*0.5,y+23,_w,_h);
	draw_set_halign(fa_center);
	draw_set_color(c_white);
	draw_text(x+192,y+28,battleText);
}