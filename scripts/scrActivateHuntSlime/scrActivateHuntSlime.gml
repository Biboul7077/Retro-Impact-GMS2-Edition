function ActivateHuntSlime()
{
	switch (global.questStatus.HuntingSlimeQuest) {
	    case 0: //not started
	    {
			enemyArray = [oAnemoSlime,oAnemoSlime,oAnemoSlime,oAnemoSlime,oAnemoSlime]
			SpawnEnemies(x, y, enemyArray, 32);
			global.questStatus.HuntingSlimeQuest = 1;
		}
		break;
		
	    case 1: //count how many slimes remains and go to the next if there is no one left
	    {
			var _num = instance_number(oAnemoSlime);
			if (_num <= 0)
			{
				global.questStatus.HuntingSlimeQuest = 2;
			}
		}
		break;
		
		case 2: //rewards and destroy object
		{
			global.adventureXP += 300;
			entityArray = array_create(5, oCoin);
			DropItems(x,y,entityArray)
			instance_destroy();
		}
		break;
	}
}