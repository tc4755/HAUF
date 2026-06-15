/// @desc acts

justacted = true

switch (lastaction) {
	case 0:
		global.msg = [
			"* TESTMONSTER - ATK 0 DEF 5\n* Despite the alphabetic nature\n  of monster identification...",
			"* ...^1this one likes to use\n  numbers whenever possible."
		]
	break
		
	case 1:
		global.msg = ["* You talk to the TestMonster."]
	break
		
	case 2:
		global.msg = ["* You worship the TestMonster.^1&* It blushes."]
		spareable = true
		image_blend = merge_colour(image_blend, #ffbbd4, 0.2)
		global.flavortext = $"* TestMonster {myid} is too flattered&  to continue fighting."
		if (hp < maxhp) {
			global.flavortext = $"* TestMonster {myid} is too confused&  to continue fighting."
			confused = true
		}
	break
}