if (1 <= global.questStatus.UnexpectedPower) && (global.questStatus.UnexpectedPower <= 9)
{
	triggerScript = ActivateUnexpectedPower;
	triggerQuest = global.questStatus.UnexpectedPower;
} else if global.questStatus.UnexpectedPower >= 10 {
	instance_destroy();
}