//Draw Background Art
draw_set_alpha(0.5)
draw_set_colour(c_black)
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);
draw_rectangle(x,y,x+RESOLUTION_W,y+RESOLUTION_H,false)

draw_set_alpha(0.6);
draw_set_colour(0x3E4557);
draw_roundrect(x+36,y+18,x+356,y+198,false);

var _recipeX = x+48;
var _recipeY = y+30;
var _recipeSelected = -1;
var _foodList = global.playerInventoryFood;
var _recipeList = array_filter(_foodList,function(_food, _index){return (_food.unlockedRecipe);});
var _recipeListLength = array_length(_recipeList);
for (var i = 0; i < _recipeListLength; ++i) {
    var _recipe = _recipeList[i];
	var _recipeIndex = RecipeFindIndex(_recipe,_foodList);
	
	if _recipeX <= mouse_x && mouse_x <= _recipeX + 16
	{
		if _recipeY <= mouse_y && mouse_y <= _recipeY + 16
		{
			if mouse_check_button_pressed(mb_left)
			{
				selectedRecipe = _recipeIndex;
			}
		}
	}
	
	draw_set_alpha(1.0);
	draw_set_colour(c_white);
	if !CheckIngredients(_recipe.ingredients)
	{
		draw_set_alpha(0.9);
		draw_set_colour(c_black);
	}
	draw_sprite(sIconFrame,_recipe.rarity,_recipeX,_recipeY);
	draw_sprite(sIconFood,_recipeIndex,_recipeX,_recipeY);
	if (i+1) mod 9 == 0
	{
		_recipeY += 20;
		_recipeX = x+48;
	}
	else _recipeX += 20;
}
selectedRecipe = clamp(selectedRecipe + gamepad_button_check_pressed(0,gp_padr)-gamepad_button_check_pressed(0,gp_padl),RecipeFindIndex(_recipeList[0],_foodList), _recipeListLength);
draw_set_alpha(1.0);

if selectedRecipe != -1
{
	var _descX = x+236
	var _descY = y+19
	var _recipe = _foodList[selectedRecipe];
	draw_sprite_stretched(sIconFrame,_recipe.rarity, _descX,_descY,121,64);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_sprite_ext(sIconFood,selectedRecipe,_descX+40,_descY+8,3,3,0,c_white,1.0);
	draw_set_colour(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_text_ext(_descX+8,_descY+62,Text(_recipe.desc),8,108);
	if !isCooking && !isShowingResult
	{
		if CheckIngredients(_recipe.ingredients)
		{
			draw_sprite_stretched(sButton,0,_descX+8,_descY+160,108,16);
			draw_set_colour(0x59443D);
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
			draw_text(_descX+62,_descY+168,"Start Cooking");
			if _descX+8 <= mouse_x && mouse_x <= _descX+108
			{
				if _descY+160 <= mouse_y && mouse_y <= _descY+184
				{
					if mouse_check_button_pressed(mb_left)
					{
						isCooking = true;
						targetX = _recipe.target[0];
						targetBorder = _recipe.target[1];
						ConsumeIngredients(_recipe);
					}
				}
			}
			if gamepad_button_check_pressed(0,gp_face1)
			{
				isCooking = true;
				targetX = _recipe.target[0];
				targetBorder = _recipe.target[1];
				ConsumeIngredients(_recipe);
			}
		} else {
			draw_sprite_stretched(sMark,0,_descX+8,_descY+160,108,16);
			draw_set_colour(c_white);
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
			draw_text(_descX+62,_descY+168,"Sorry Raiden");
		}
	}
}

if isCooking
{
	var _cookingBarX = x+36;
	var _cookingBarY = y+166;
	draw_set_alpha(1.0)
	draw_set_color(c_white);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_sprite(sCookingBar,0,_cookingBarX,_cookingBarY);
	draw_set_color(0xB3E9EC);
	draw_rectangle(_cookingBarX+targetX-targetBorder,_cookingBarY+11,_cookingBarX+targetX+targetBorder,_cookingBarY+20,false);
	draw_set_color(0x40C0FF);
	draw_rectangle(_cookingBarX+targetX-targetBorder*0.4,_cookingBarY+11,_cookingBarX+targetX+targetBorder*0.4,_cookingBarY+20,false);

	draw_set_color(c_white);
	draw_sprite(sCookingCursor,0,_cookingBarX+cursorX,_cookingBarY);
}

if isShowingResult
{
	var _recipe = _foodList[selectedRecipe];
	alphaShowingResult += 0.05;
	ShowGettingItem(sIconFood,selectedRecipe,_recipe.rarity)
}

if !(isShowingResult || isCooking)
{
	var _exitX = x+344;
	var _exitY = y+26;
	draw_set_colour(c_white);
	draw_set_alpha(1.0);
	draw_sprite(sExit,0,_exitX,_exitY);
	if _exitX <= mouse_x && mouse_x <= _exitX + 16
	{
		if _exitY <= mouse_y && mouse_y <= _exitY + 16
		{
			if mouse_check_button_pressed(mb_left) QuitCooking();
		}
	}
	if InputPressed(INPUT_VERB.CANCEL) QuitCooking();
}