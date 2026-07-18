dialogue_choicerpreset_yesno()
mymsg = [
	"* (I want to show \\shake 1;you\\shake; something.^1)&* Ribbit.",
	"* (Fight the frog?)^1\\choice;\n\n         Yes         No"
]

interact_chain = function() {
	switch (dialoguei++) {
		
		case 0:
			if (global.choice == 0) {
				dialoguebox = battle_start(EncounterID.NobodyCame)
			} else {
				global.interacting = false
				interacting = false
			}
		break
		
		case 1:
			global.interacting = true
			dialoguebox = instance_create_depth(0, 0, 0, cs__base)
			dialoguebox.data = [
				{
					action : function() {},
					delay : 30
				},
				{
					action : function() {
						global.msg = ["* (Sorry,^1 I forgot to show up.^1)\n* Ribbit."]
					},
					dialogue : true
				},
				{
					action : function() {
						global.interacting = false
					}
				}
			]
		break
		
		case 2:
			global.interacting = false
			interacting = false
		break
	}
}