/// @desc trigger the script


if triggerQuest = triggerQuestComplete instance_destroy();

if instance_exists(oPlayer) && position_meeting(oPlayer.x, oPlayer.y, self)
{
	if triggerScript != -1 script_execute(triggerScript);
}