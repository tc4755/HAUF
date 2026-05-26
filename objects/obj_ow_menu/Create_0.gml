soulcolor = c_red

enum MenuState {
	None,
	Inactive,
	Save,
	Main,
	Item,
	Item2,
	Stat,
	Cell
}

mywriter = noone

hasitems = array_length(global.save.item) > 0
cancell = global.save.game.cancell

state = MenuState.None
savemenu = false

menui = [0, 0, 0]
menui_cell = 0
savemenui = 0

mainmenumax = 1 + cancell

event_user(0)