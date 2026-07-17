randomise()

global.feature = {
	wristband : true,		// C to skip dialogue
	sparecolor : "yellow",	// yellow by default
	
	// undertale movement accuracy
	friskdance : true,		// wall humping
	stickynpcs : true,		// true = unable to slide against npcs. false = npcs collide like walls
	stickywalls: true,		// true = unable to slide against walls in some scenarios
	rightframe : true,		// true = right walking animation will start at different frame
	facingdelay: true,		// true = facing sprite changes happen after 1 frame. false = it's instant
	
	// misc undertale accuracy
	battle_menu_overlap : true	// true = when switching battle menu, previous menu will show for a single frame
}

global.paused = false

// dialogue
global.typer = TyperID.Overworld
global.instawrite = false
global.autoconfirm = 0
	
// stats
global.maxitems = 8

ini_open("config.ini")
global.currentsave = ini_read_string("Game", "SaveFile", "save.json")
ini_close()

global.save = {}
global.maxhp = 20

// base stat
global.atkraw = 10
global.defraw = 10
// from item
global.atkit = 0
global.defit = 0

global.atk = global.atkraw
global.def = global.defraw

// battle specific
global.battlestate = BattleState.Outside
global.invtime = 30
	
// overworld
global.markerid = ""
global.interacting = false

global.facing = Facing.Down

global.encounter = 0
	
// config
config_init()
audio_group_load(audiogroup_music)
display_set_gui_size(640, 480)