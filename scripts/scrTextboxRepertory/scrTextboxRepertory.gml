function DialogueRepertory(_textID)
{
	switch (_textID)
	{
		case "WANDERERS_TRAIL_Part1":
			TextSetup("WANDERERS_TRAIL_Paimon_1", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_2", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Traveler_1", CHARACTER.NPC);
			TextSetup("WANDERERS_TRAIL_Traveler_2", CHARACTER.NPC);
			TextSetup("WANDERERS_TRAIL_Traveler_3", CHARACTER.NPC);
			TextSetup("WANDERERS_TRAIL_Traveler_4", CHARACTER.NPC);
			TextSetup("WANDERERS_TRAIL_Traveler_5", CHARACTER.NPC);
			TextSetup("WANDERERS_TRAIL_Paimon_3", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_4", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_5", CHARACTER.PAIMON);
			break;
		case "WANDERERS_TRAIL_Part2":
			TextSetup("WANDERERS_TRAIL_Paimon_6", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_7", CHARACTER.PAIMON);
			break;
		case "WANDERERS_TRAIL_Part3":
			TextSetup("WANDERERS_TRAIL_Paimon_8", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_9", CHARACTER.PAIMON);
			TextSetup("WANDERERS_TRAIL_Paimon_10", CHARACTER.PAIMON);
			break;
		case "BIRD_EYE_VIEW_Part1":
			TextSetup("BIRD_EYE_VIEW_Paimon_1", CHARACTER.PAIMON);
			break;
		case "BIRD_EYE_VIEW_Part2":
			TextSetup("BIRD_EYE_VIEW_Paimon_2", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_3", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_4", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_5", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_6", CHARACTER.PAIMON);
			break;
		case "BIRD_EYE_VIEW_WalkAway":
			TextSetup("BIRD_EYE_VIEW_Paimon_7", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_8", CHARACTER.PAIMON);
			break;
		case "BIRD_EYE_VIEW_Part3":
			TextSetup("BIRD_EYE_VIEW_Paimon_9", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_10", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_11", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_12", CHARACTER.PAIMON);
			TextSetup("BIRD_EYE_VIEW_Paimon_13", CHARACTER.PAIMON);
			break;
		case "UNEXPECTED_POWER_Part1":
			TextSetup("UNEXPECTED_POWER_Paimon_1", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_2", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_3", CHARACTER.PAIMON);
			OptionSetup(Text("UNEXPECTED_POWER_Option1"), "UNEXPECTED_POWER_Part2");
			OptionSetup(Text("UNEXPECTED_POWER_Option2"), "UNEXPECTED_POWER_Part3");
			break;
		case "UNEXPECTED_POWER_Part2":
			TextSetup("UNEXPECTED_POWER_Paimon_4", CHARACTER.PAIMON);
			break;
		case "UNEXPECTED_POWER_Part3":
			TextSetup("UNEXPECTED_POWER_Paimon_5", CHARACTER.PAIMON);
			break;
		case "UNEXPECTED_POWER_Part4":
			TextSetup("UNEXPECTED_POWER_Paimon_6", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_7", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_8", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_9", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_10", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_11", CHARACTER.PAIMON);
			break;
		case "UNEXPECTED_POWER_Part5":
			TextSetup("UNEXPECTED_POWER_Paimon_12", CHARACTER.PAIMON);
			TextSetup("UNEXPECTED_POWER_Paimon_13", CHARACTER.PAIMON);
			break;
		case "QUEST_HatStart":
			TextSetup("QUEST_HatStart1", CHARACTER.NPC);
			TextSetup("QUEST_HatStart2", CHARACTER.NPC);
			TextSetup("QUEST_HatStart3", CHARACTER.NPC);
			OptionSetup(Text("QUEST_Accept"), "QUEST_HatAccept");
			OptionSetup(Text("QUEST_Decline"), "QUEST_HatDecline");
			break;
		case "QUEST_HatAccept":
			TextSetup("QUEST_HatAccepted", CHARACTER.NPC);
			TextSetup("QUEST_HatDetails", CHARACTER.NPC);
			global.questStatus.TheHatQuest = 1;
			break;
		case "QUEST_HatStartFound":
			with oQuestie sprite_index = sQuestyHat;
			with oHat instance_destroy();
			PlayerDropItem();
			TextSetup("QUEST_HatStartFound1", CHARACTER.NPC);
			TextSetup("QUEST_HatStartFound2", CHARACTER.NPC);
			ChangeAdventureXp(200)
			global.questStatus.TheHatQuest = 2;
			break;
		case "QUEST_HatStartWrong":
			TextSetup("QUEST_HatStartWrong", CHARACTER.NPC);
			break;
		case "QUEST_HatDecline":
			TextSetup("QUEST_HatDeclined", CHARACTER.NPC);
			break;
		case "QUEST_HatReminder":
			TextSetup("QUEST_HatDetails", CHARACTER.NPC);
			TextSetup("QUEST_HatReminder", CHARACTER.NPC);
			break;
		case "QUEST_HatWrongItem":
			TextSetup("QUEST_HatWrongItem", CHARACTER.NPC);
			break;
		case "QUEST_HatFound":
			with oQuestie sprite_index = sQuestyHat;
			with oHat instance_destroy();
			PlayerDropItem();
			TextSetup("QUEST_HatFound", CHARACTER.NPC);
			TextSetup("QUEST_HatStartFound2", CHARACTER.NPC);
			ChangeAdventureXp(150)
			global.questStatus.TheHatQuest = 2;
			break;
		case "QUEST_HatThanks":
			TextSetup("QUEST_HatThanks", CHARACTER.NPC);
			break;
		case "SHOP_NoDesc":
			TextSetup("SHOP_NoDesc", CHARACTER.NPC);
			OptionSetup(Text("SHOP_Accept"), "SHOP_Buy");
			OptionSetup(Text("SHOP_Decline"), "SHOP_Decline");
			break;
		case "SHOP_Buy":
			with oPlayer PurchaseItem(activate.item, activate.itemCost, activate.itemAmount);
			break;
		case "SHOP_Bomb":
			TextSetup("SHOP_Bomb", CHARACTER.NPC);
			OptionSetup(Text("SHOP_Accept"), "SHOP_Buy");
			OptionSetup(Text("SHOP_Decline"), "SHOP_Decline");
			break;
		case "DESC_Bomb":
			TextSetup("DESC_Bomb", CHARACTER.NPC);
			break;
		case "SHOP_Bow":
			TextSetup("SHOP_Bow", CHARACTER.NPC);
			OptionSetup(Text("SHOP_Accept"), "SHOP_Buy");
			OptionSetup(Text("SHOP_Decline"), "SHOP_Decline");
			break;
		case "DESC_Bow":
			TextSetup("DESC_Bow", CHARACTER.NPC);
			break;
		case "SHOP_Hook":
			TextSetup("SHOP_Hook", CHARACTER.NPC);
			OptionSetup(Text("SHOP_Accept"), "SHOP_Buy");
			OptionSetup(Text("SHOP_Decline"), "SHOP_Decline");
			break;
		case "DESC_Hook":
			TextSetup("DESC_Hook", CHARACTER.NPC);
			break;
		case "DESC_NoDesc":
			TextSetup("DESC_NoDesc", CHARACTER.NPC);
			break;
		case "SHOP_NotEnough":
			TextSetup("SHOP_NotEnough", CHARACTER.NPC);
			break;
		case "STATUE_SEVEN":
			TextSetup("STATUE_SEVEN", CHARACTER.NPC);
			OptionSetup(Text("STATUE_SEVEN_Resonate"), "LEAVE");
			OptionSetup(Text("STATUE_SEVEN_Worship"), "LEAVE");
			OptionSetup(Text("STATUE_SEVEN_Bless"), "STATUE_SEVEN_Bless");
			OptionSetup(Text("STATUE_SEVEN_Leave"), "LEAVE");
			break;
		case "STATUE_SEVEN_BirdEyeView":
			TextSetup("STATUE_SEVEN", CHARACTER.NPC);
			OptionSetup(Text("STATUE_SEVEN_Resonate"), "LEAVE");
			break;
		case "STATUE_SEVEN_Bless":
			for (var i = 0; i < array_length(global.party); ++i)
			{
			    global.party[i].hp = global.party[i].hpMax;
			}
			break;
	}
}