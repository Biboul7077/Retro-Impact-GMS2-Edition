global.playerInventoryMaterial = [
	{name:"Mushroom",rarity:0,amount:0},
	{name:"Sweet Flower",rarity:0,amount:0},
	{name:"Carrot",rarity:0,amount:0},
	{name:"Radish",rarity:0,amount:0},
	{name:"Snapdragon",rarity:0,amount:0},
	{name:"Mint",rarity:0,amount:0},
	{name:"Wheat",rarity:0,amount:0},
	{name:"Cabbage",rarity:0,amount:0},
	{name:"Pinecone",rarity:0,amount:0},
	{name:"Lotus Head",rarity:0,amount:0},
	{name:"Tomato",rarity:0,amount:0},
	{name:"Onion",rarity:0,amount:0},
	{name:"Potato",rarity:0,amount:0},
	{name:"Fish",rarity:0,amount:0},
	{name:"Fowl",rarity:0,amount:0},
	{name:"Raw Meat",rarity:0,amount:0},
	{name:"Egg",rarity:0,amount:0},
	{name:"Flour",rarity:0,amount:0},
	{name:"Pepper",rarity:1,amount:0},
	{name:"Cream",rarity:1,amount:0},
	{name:"Milk",rarity:1,amount:0}
];

global.playerInventoryFood = [
	{name:"Apple",rarity:0,unlockedRecipe: false,ingredients:-1,target:-1,amount:0,desc:"DESC_Apple"},
	{name:"Chicken Mushroom Skewer",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.MUSHROOM,MATERIAL.FOWL],target:[210,50],amount:0,desc:"DESC_FowlSkewer"},
	{name:"Fisherman's Toast",rarity:1,unlockedRecipe: true,ingredients:[MATERIAL.FLOUR,MATERIAL.FLOUR,MATERIAL.FLOUR,MATERIAL.TOMATO,MATERIAL.TOMATO,MATERIAL.ONION,MATERIAL.MILK],target:[210,50],amount:0,desc:"DESC_FishToast"},
	{name:"Fried Radish Balls",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.FLOUR,MATERIAL.FLOUR,MATERIAL.FLOUR,MATERIAL.RADISH,MATERIAL.RADISH,MATERIAL.PEPPER],target:[210,50],amount:0,desc:"DESC_RadishBalls"},
	{name:"Mondstadt Grilled Fish",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.PEPPER,MATERIAL.FISH],target:[210,50],amount:0,desc:"DESC_GrilledFish"},
	{name:"Radish Veggie Soup",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.MINT,MATERIAL.RADISH],target:[210,30],amount:0,desc:"DESC_RadishVeggieSoup"},
	{name:"Satisfying Salad",rarity:1,unlockedRecipe: true,ingredients:[MATERIAL.CABBAGE,MATERIAL.CABBAGE,FOOD.APPLE,FOOD.APPLE,MATERIAL.EGG,MATERIAL.POTATO],target:[210,50],amount:0,desc:"DESC_SatisfyingSalad"},
	{name:"Steak",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.MEAT,MATERIAL.MEAT],target:[210,50],amount:0,desc:"DESC_Steak"},
	{name:"Sweet Madame",rarity:1,unlockedRecipe: true,ingredients:[MATERIAL.SWEETFLOWER,MATERIAL.SWEETFLOWER,MATERIAL.FOWL,MATERIAL.FOWL],target:[80,40],amount:0,desc:"DESC_SweetMadame"},
	{name:"Teyvat Fried Egg",rarity:0,unlockedRecipe: true,ingredients:[MATERIAL.SWEETFLOWER,MATERIAL.SWEETFLOWER,MATERIAL.FOWL,MATERIAL.FOWL],target:[210,50],amount:0,desc:"DESC_FriedEgg"},
	{name:"Cream Stew",rarity:0,unlockedRecipe: false,ingredients:[MATERIAL.MEAT,MATERIAL.MEAT,MATERIAL.CREAM,MATERIAL.CREAM,MATERIAL.SNAPDRAGON],target:[80,40],amount:0,desc:"DESC_CreamStew"},
];

global.playerInventoryCharacter = [
	{name:"Slime Condensate",rarity:0,amount:0},
	{name:"Slime Secretion",rarity:1,amount:0},
	{name:"Slime Concentrate",rarity:2,amount:0},
	{name:"Damaged Mask",rarity:0,amount:0},
	{name:"Stained Mask",rarity:1,amount:0},
	{name:"Ominous Mask",rarity:2,amount:0}
]