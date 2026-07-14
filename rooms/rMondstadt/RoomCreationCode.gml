if !audio_is_playing(mscDuskInMondstadt)
{
	audio_stop_all();
	audio_play_sound(mscDuskInMondstadt,PRIO_MUSIC,true);
}