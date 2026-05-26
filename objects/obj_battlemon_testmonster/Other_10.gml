/// @desc acts

justacted = true

switch (lastaction) {
	case 0:
		global.msg = ["* TESTMONSTER - ATK 0 DEF 5&* Check description."]
	break
		
	case 1:
		global.choices = [
			[5, 2], // x, y
			[17, 2],
		]
		global.msg = ["* You talk to the TestMonster."]
	break
		
	case 2:
		global.msg = ["* You worship the TestMonster.^1&* It blushes."]
		spareable = true
		image_blend = merge_colour(image_blend, #ffbbd4, 0.2)
		global.flavortext = string("* TestMonster " + string(myid + 1) + " is too flattered&  to continue fighting.")
		if (hp < maxhp) {
			global.flavortext = "* TestMonster " + string(myid + 1) + " is too confused&  to continue fighting."
			confused = true
		}
	break
}