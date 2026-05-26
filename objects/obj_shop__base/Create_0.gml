state = ShopState.Main
statejustchanged = true
nextstate = state

cansell = false

music = noone

music_volume = 1

with (obj_shopkeeper__base)
	myshop = other

buydata = [
	{
		item : Item.MonsterCandy,
		label : "10G - Monster Candy",
		price : 10,
		info : "Heals 10HP\nExample item"
	}
]
talkdata = [
	{
		label : "Placeholder",
		msg : ["* Placeholder Talk message"]
	}
]

dialogue = {
	intro : "* placeholder\nwelcome text",
	flavor : "* placeholder\nmain menu\nflavor",
	
	buy_flavor : "placeholder\nbuy menu\nflavor",
	buy_didntbuy : "placeholder\nbuy cancel",
	buy_success : "placeholder\nbuy success",
	buy_poor : "placeholder\nnot enough\nmoney",
	buy_nospace : "placeholder\nnot enough\nspace",
	
	sell_reject : ["* placeholder\n  sell reject message"],
	talk_flavor : "placeholder\ntalk menu\nflavor",
    
    exit_msg : ["* placeholder\n  exit message"]
}
justentered = true

cursor = {
	main : 0,
	buy : 0,
	buyprompt : 0,
	talk : 0,
}

writer = noone

buycurrentflavor = "buy_flavor"

shopinfo_curve = animcurve_get_channel(ac_shopinfoslidein, "curve1")
shopinfo_progress = 0
shopinfo_surface = -1
shopinfo_pos = 0