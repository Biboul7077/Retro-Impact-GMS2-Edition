var accept_key = InputPressed(INPUT_VERB.ACCEPT);

var textbox_x = 0;
var textbox_y = RESOLUTION_H - textbox_h - border;

/// SETUP
if setup == false
{
	setup = true
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
	draw_set_font(fntText);
	
	if string_length(text[0]) <= 0 instance_destroy();
	
	//loop through the pages
	for (var p = 0; p < pageNumber; p++)
	{
		//find how many characters are on each page and store that number in the text_length array
		text_length[p] = string_length(text[p]);
		
		for (var c = 0; c < text_length[p]; c++)
		{
			var _charPos = c + 1;
			char[c, p] = string_char_at(text[p], _charPos);
			
			var _textUpToChar = string_copy(text[p], 1, _charPos);
			var _currentTextWidth = string_width(_textUpToChar) - string_width(char[c, p]);
			
			if char[c, p] == " "
			{
				last_free_space = _charPos + 1
			}
			
			if _currentTextWidth - line_break_offset[p] > line_width
			{
				line_break_pos[line_break_num[p], p] = last_free_space;
				line_break_num[p]++;
				var _textUpToLastSpace = string_copy(text[p], 1, last_free_space);
				var _lastFreeSpaceString = string_char_at(text[p], last_free_space);
				line_break_offset[p] = string_width(_textUpToLastSpace) - string_width(_lastFreeSpaceString);
			}
		}
		
		for (var c = 0; c < text_length[p];  c++)
		{
			var _charPos = c + 1;
			var _textX = textbox_x + border;
			var _textY = textbox_y + border;
			var _textUpToChar = string_copy(text[p], 1, _charPos);
			var _currentTextWidth = string_width(_textUpToChar) - string_width(char[c, p]);
			var _textLine = 0;
			
			for (var lineBreak = 0; lineBreak < line_break_num[p]; lineBreak++)
			{
				if _charPos >= line_break_pos[lineBreak, p]
				{
					var _str_copy = string_copy(text[p], line_break_pos[lineBreak, p], _charPos - line_break_pos[lineBreak, p]);
					_currentTextWidth = string_width(_str_copy);
				
					_textLine = lineBreak + 1;
				}
			}
			
			char_x[c, p] = _textX + _currentTextWidth;
			char_y[c, p] = _textY + _textLine * line_sep;
		}
	}
}

//typing the text
if text_pause_timer <= 0
{
	if draw_char < text_length[page]
	{
		draw_char += global.textSpeed;
		draw_char = clamp(draw_char, 0, text_length[page])
		var _checkChar = string_char_at(text[page], draw_char);
		if _checkChar == "." || _checkChar == "?" || _checkChar == "!"
		{
			text_pause_timer = text_pause_time;
			if !audio_is_playing(speaker_audio[page]) audio_play_sound(speaker_audio[page], PRIO_FX, false);
		}
		else {
			if snd_count < snd_delay
			{
				snd_count++;
			} else {
				snd_count = 0;
				audio_play_sound(speaker_audio[page], PRIO_FX, false);
			}
		}
	}
} else {
	text_pause_timer--;
}

//flip through pages
if accept_key
{
	//if the typing is done
	if draw_char == text_length[page]
	{
		//next page
		if page < pageNumber - 1
		{
			page++;
			draw_char = 0;
		}
		//destroy textbox
		else
		{
			if option_number > 0
			{
				var _optionID = option_link_id[option_pos]
				with oCutscene
				{
					array_insert(sceneInfo, scene + 1, [CutsceneDialogue,[_optionID]])
				}
			}
			instance_destroy();
		}
	}
	//if not done typing
	else
	{
		draw_char = text_length[page];
	}
}

textbox_img += textbox_img_spd;

if speaker_sprite[page] != noone
{
	draw_sprite(speaker_sprite[page], speaker_image[page], portrait_x_offset[page], 64)
}

draw_sprite_stretched(
	textbox_sprite[page],
	textbox_img,
	textbox_x,
	textbox_y,
	textbox_w,
	textbox_h
);

if draw_char == text_length[page] && page == pageNumber - 1
{
	option_pos += InputPressed(INPUT_VERB.DOWN) - InputPressed(INPUT_VERB.UP);
	option_pos = clamp(option_pos, 0, option_number - 1);
	
	var _opSpace = 24;
	var _opBorder = 4;
	var _opX = textbox_x + _opSpace;
	var _opY = textbox_y;
	
	for (var op = 0; op < option_number; op++)
	{
		var _opWidth = (string_width(option[op]) + _opBorder*2);
		var _opHeight = (string_height(option[op]) + _opBorder*2);
		var _opSpaces = _opSpace*option_number - _opSpace*op;
		var _opIndex = 0;
		
		if option_pos == op
		{
			_opIndex = 1;
		}
		
		draw_sprite_stretched(sTextbox, _opIndex, _opX, _opY - _opSpaces, _opWidth, _opHeight)
		draw_text(_opX + _opBorder, _opY - _opSpaces + _opBorder, option[op]);
	}
}

for (var c = 0; c < draw_char; c++)
{
	var float_y = 0;
	if float_text[c, page] == true
	{
		float_dir[c, page] += -6;
		float_y = dsin(float_dir[c, page]) * 3;
	}
	
	var shake_x = 0;
	var shake_y = 0;
	if shake_text[c, page] == true
	{
		shake_timer[c, page]--;
		if shake_timer[c, page] <= 0
		{
			shake_timer[c, page] = irandom_range(4, 8);
			shake_dir[c, page] = irandom(360);
		}
		if shake_timer[c, page] <= 2
		{
			shake_x = lengthdir_x(1, shake_dir[c, page]);
			shake_y = lengthdir_y(1, shake_dir[c, page]);
		}
	}
	
	if censored_text[c, page] == true
	{
		censored_timer[c, page]--;
		if censored_timer[c, page] <= 0
		{
			censored_timer[c, page] = irandom_range(4, 8);
			char[c, page] = chr(irandom_range(32, 127));
		}
	}
	
	var chr_x = char_x[c, page] + shake_x;
	var chr_y = char_y[c, page] + float_y + shake_y;
	draw_text_color(chr_x, chr_y, char[c, page], col1[c, page], col2[c, page], col3[c, page], col4[c, page], 1);
}