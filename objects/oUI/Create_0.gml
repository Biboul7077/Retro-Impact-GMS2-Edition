depth = -999;

dsMenuMain = CreateMenuPage(
	["CONTINUE", MENU_ELEMENT_TYPE.SCRIPT_RUNNER, ResumeGame],
	["SETTINGS", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.SETTINGS],
	["SAVE & QUIT", MENU_ELEMENT_TYPE.SCRIPT_RUNNER, MainMenu],
	["SAVE & QUIT TO DESKTOP", MENU_ELEMENT_TYPE.SCRIPT_RUNNER, ExitGame]
);

dsMenuSettings = CreateMenuPage(
	["AUDIO", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.AUDIO],
	["DIFFICULTY", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.DIFFICULTY],
	["GRAPHICS", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.GRAPHICS],
	["CONTROLS", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.CONTROLS],
	["LANGUAGE", MENU_ELEMENT_TYPE.SHIFT, ChangeLanguage, global.locale, ["ENGLISH","FRANCAIS","DEUTSCH"]],
	["BACK", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.MAIN]
);

dsMenuAudio = CreateMenuPage(
	["MASTER", MENU_ELEMENT_TYPE.SLIDER, ChangeVolume, 1, [0,1]],
	["SOUNDS", MENU_ELEMENT_TYPE.SLIDER, ChangeVolume, 1, [0,1]],
	["MUSIC", MENU_ELEMENT_TYPE.SLIDER, ChangeVolume, 1, [0,1]],
	["BACK", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.SETTINGS]
);

dsMenuDifficulty = CreateMenuPage(
	["ENEMIES", MENU_ELEMENT_TYPE.SHIFT, ChangeDifficulty, 0, ["HARMLESS","NORMAL","TERRIBLE"]],
	["ALLIES", MENU_ELEMENT_TYPE.SHIFT, ChangeDifficulty, 0, ["DIM-WITTED","NORMAL","HELPFUL"]],
	["BACK", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.SETTINGS]
);

dsMenuGraphics = CreateMenuPage(
	["RESOLUTION", MENU_ELEMENT_TYPE.SHIFT, ChangeResolution, global.resolution, ["384 x 216","768 x 432","1152 x 874","1536 x 874","1920 x 1080"]],
	["WINDOW MODE", MENU_ELEMENT_TYPE.TOGGLE, ChangeWindowMode, 1, ["FULLSCREEN","WINDOWED"]],
	["BACK", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.SETTINGS]
);

dsMenuControls = CreateMenuPage(
	["UP", MENU_ELEMENT_TYPE.INPUT, -1, INPUT_VERB.UP],
	["LEFT", MENU_ELEMENT_TYPE.INPUT, -1, INPUT_VERB.LEFT],
	["DOWN", MENU_ELEMENT_TYPE.INPUT, -1,  INPUT_VERB.DOWN],
	["RIGHT", MENU_ELEMENT_TYPE.INPUT, -1,  INPUT_VERB.RIGHT],
	["DODGE", MENU_ELEMENT_TYPE.INPUT, -1,  INPUT_VERB.SPECIAL],
	["BACK", MENU_ELEMENT_TYPE.PAGE_TRANSFER, MENU_PAGE.SETTINGS]
);

page = 0;
menuPages = [dsMenuMain, dsMenuSettings, dsMenuAudio, dsMenuDifficulty, dsMenuGraphics, dsMenuControls];
var _arrayLen = array_length(menuPages);

for (var i = 0; i < _arrayLen; ++i) {
    menuOptions[i] = 0;
}

inputting = false;

surfMinimapBg = -1;
surfMinimapEntities = -1;
h = room_height/TILE_SIZE;
w = room_width/TILE_SIZE;
x = 8
y = 8

function RefreshMapBG()
{
	surfMinimapBg = surface_create(w,h);
	var _surftemp = surface_create(room_width,room_height);
	surface_set_target(_surftemp)
		draw_clear(c_black);
		draw_tilemap(layer_tilemap_get_id(layer_get_id("Tiles_Main")),0,0);
	surface_reset_target();
	surface_set_target(surfMinimapBg);
		draw_surface_stretched(_surftemp,0,0,w,h);
	surface_reset_target();
	surface_free(_surftemp);
}

RefreshMapBG();

inventory = 4;