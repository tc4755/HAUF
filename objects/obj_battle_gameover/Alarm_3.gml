stage = 3

global.canconfirmtext = true
global.canskiptext = true
global.instawrite = false

global.typer = TyperID.Large
global.msg = [
	"  Placeholder GAMEOVER",
	string("  {0}, Stay determined!", global.save.stat.name)
]
instance_create_depth(100, 300, depth - 2, obj_dialogue_writer)