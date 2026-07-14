if !audio_is_playing(mscWindWashedMoutains)
{
	audio_stop_all();
	audio_play_sound(mscWindWashedMoutains,PRIO_MUSIC,true);
}