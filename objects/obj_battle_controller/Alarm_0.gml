/// @desc start turn / speech bubble

global.battlestate = BattleState.MonTalking
nextstate = BattleState.MonTurn
event_user(0)
global.bubblesdone = false
obj_battlemon__base.alarm[0] = 1