function ActivateShop(_shopID)
{
	var _instScene = instance_create_layer(0,0,"Instances",oCutscene);
	with _instScene
	{
		sceneInfo = [
			[CutsceneDialogue,[_shopID]]
		]
	}
}