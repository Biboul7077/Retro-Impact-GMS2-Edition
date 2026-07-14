// Inherit the parent event
event_inherited();

sprite_index = sChestCommon;
image_speed = 0.0;

state = ChestFree;

ChestOpeningRequirement = function (){ return true }