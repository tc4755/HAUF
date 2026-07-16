event_inherited()

// feather ignore GM1005
music = audio_play_sound(mus_shop, 2, true, , , 2)

buydata = [
	{
		item : Item.MonsterCandy,
		label : "10G - Monster Candy",
		price : 10,
		info : "Heals 10HP\nExample item"
	}, {
		item : Item.MonsterCandy,
		label : "10G - Monster Candy",
		price : 10,
		info : "Heals 10HP\nExample item"
	}, {
		item : Item.MonsterCandy,
		label : "10G - Monster Candy",
		price : 10,
		info : "Heals 10HP\nExample item"
	}, {
		item : Item.MonsterCandy,
		label : "10G - Monster Candy",
		price : 10,
		info : "Heals 10HP\nExample item"
	},
]
talkdata = [
	{
		label : "Say hello",
		msg : [
			"\\shop_emo S;* Welcome to senusland!",
			"\\shop_emo D;* Not saying you're welcome or\n  anything."
		]
	},
	{
		label : "Say hello (PROBABLY NEW)",
		labelcolor : c_yellow,
		msg : [
			"\\shop_emo S;* Welcome to senusland!",
			"\\shop_emo D;* Not saying you're welcome or\n  anything."
		]
	}
]

with (dialogue) {
	intro = "* IM God"
}