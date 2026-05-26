global.save.battlemoral.killedlast = false
global.save.battlemoral.sparedlast = false
global.save.battlemoral.fledlast = false
global.awaymonsters = 0
global.deadmonsters = 0
global.turn = 0
fc_battle_boxsize_reset()
global.bubblesdone = false

//global.battlestate = BattleState.Buttons
statejustchanged = true
nextstate = BattleState.MonTurn
transitioning = false

writer = noone
oldwriter = noone
music = noone

quickmode = false // quick encounter mode
won = false

choices = [[false, false, false, false, false, false]]
page = 0
maxpage = 0
cursor = 0

prevcursor = 0
doprevcursor = false

cursorx = 0
cursory = 0
uigridright = 0

fc_battle_encountersetup()