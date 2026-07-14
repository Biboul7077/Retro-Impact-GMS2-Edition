function SetDefaultText()
{
	line_break_pos[0, pageNumber] = 999;
	line_break_num[pageNumber] = 0;
	line_break_offset[pageNumber] = 0;
	
	for (var c = 0; c < 999; c++)
	{
		col1[c, pageNumber] = c_white;
		col2[c, pageNumber] = c_white;
		col3[c, pageNumber] = c_white;
		col4[c, pageNumber] = c_white;
		
		float_text[c, pageNumber] = false;
		float_dir[c, pageNumber] = c * 20;
		
		shake_text[c, pageNumber] = false;
		shake_dir[c, pageNumber] = irandom(360);
		shake_timer[c, pageNumber] = irandom(4);
		
		censored_text[c, pageNumber] = false;
		censored_timer[c, pageNumber] = irandom(4);
	}
	
	textbox_sprite[pageNumber] = sTextbox;
	speaker_sprite[pageNumber] = noone;
	speaker_audio[pageNumber] = noone;
}

function TextSetup(_text, _character = noone, _expression = noone)
{
	SetDefaultText();
	
	text[pageNumber] = Text(_text);
	
	switch (_character)
	{
		case CHARACTER.NPC:
			speaker_sprite[pageNumber]	= noone;
			textbox_sprite[pageNumber]	= sTextbox;
			speaker_audio[pageNumber]	= sndDialogueNPC;
			break;
		default:
			speaker_sprite[pageNumber]	= noone;
			textbox_sprite[pageNumber]	= sTextbox;
			speaker_audio[pageNumber]	= sndDialoguePaimon;
			break;
	}
	speaker_image[pageNumber]	= _expression;
	
	pageNumber++;
}

function OptionSetup(_option, _linkID)
{
	option[option_number] = _option;
	option_link_id[option_number] = _linkID;
	
	option_number++;
}