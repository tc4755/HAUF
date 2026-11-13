global.items = {
	"MnstrCndy": {
		name: "Monster Candy",
		desc: [
			"* \"Monster Candy\" - Heals 10 HP\n* Has a distinct, \n^1  non-licorice flavor."
		],
		
		heal: 10,
		use: function() {
			var flavor = irandom(15)
            global.msg = ["* You ate the Monster Candy."]
            if (flavor <= 2)
                global.msg[0] += " \n* Very un-licorice-like."
            else if (flavor == 3)
                global.msg[0] += " \n* ... tastes like licorice."
		},
	},
	
	"Stick": {
		desc: [
			"* \"Stick\" - Weapon AT 0\n* Its bark is worse than\n  its bite."
		],
		equippable: false,
		consumable: false,
		
		atk: 0,
		use: function() {
			global.msg = ["* You threw the stick away.\n^1* Then picked it back up."]
		},
	},
	
	"Bandage": {
		desc: [
			"* \"Bandage\" - Heals 10 HP\n* It has already been used\n  several times."
		],
		equippable: false,
		
		def: 0,
		heal: 10,
		always_flee: true,
		
		use: function() {
			global.msg = ["* You re-applied the bandage.\n* Still kind of gooey."]
		},
	},
	
	"Ribbon": {
		name: "Faded Ribbon",
		desc: [
			"* \"Faded Ribbon\" - Armor DF 3\n* If you're cuter,^1 monsters\n  won't hit you as hard."
		],
		equippable: "armor",
		
		def: 3,
		use: function() {
			global.msg = ["* You equipped the ribbon."]
		}
	},
	
	"Toy Knife": {
		desc: [
			"* \"Toy Knife\" - Weapon AT 3\n* Made of plastic.\n* A rarity nowadays."
		],
		equippable: "weapon",
		reticle_type: "toyknife",
		
		atk: 3,
		use: function() {
			global.msg = ["* You equipped Toy Knife."]
		}
	},
}