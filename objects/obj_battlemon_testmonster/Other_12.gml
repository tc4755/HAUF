// Inherit the parent event
event_inherited();

if (lowhp)
	global.flavortext = $"* TestMonster {myid} has low HP."

if (hp <= 0)
	global.flavortext = $"* TestMonster {myid} has low HP.^2&* Of course it would.^1 It's dead."