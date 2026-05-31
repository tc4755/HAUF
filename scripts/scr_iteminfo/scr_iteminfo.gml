enum Item {
	MonsterCandy,
	Stick,
	Bandage,
	FadedRibbon,
	ToyKnife
}

global.iteminfo = []

var add_item = function(index, _name, _info, _namesh, _droppable) {
	global.iteminfo[index] = {
		name :		_name,
		info :		_info,
		namesh :	_namesh ?? _name,
		droppable :	_droppable ?? true
	}
}

add_item(	Item.MonsterCandy,
	"Monster Candy",
	["* \"Monster Candy\" - Heals 10 HP&* Has a distinct, &^1  non-licorice flavor."],
	"MnstrCndy"
)
add_item(	Item.Stick,
	"Stick",
	["* \"Stick\" - Weapon AT 0&* Its bark is worse than&  its bite."]
)
add_item(	Item.Bandage,
	"Bandage",
	["* \"Bandage\" - Heals 10 HP&* It has already been used&  several times."]
)
add_item(	Item.FadedRibbon,
	"Faded Ribbon",
	["* \"Faded Ribbon\" - Armor DF 3&* If you're cuter,^1 monsters\n  won't hit you as hard."],
	"Ribbon"
)
add_item(	Item.ToyKnife,
	"Toy Knife",
	["* \"Toy Knife\" - Weapon AT 3&* Made of plastic.&* A rarity nowadays."]
)