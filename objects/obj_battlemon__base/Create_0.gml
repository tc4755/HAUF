// stats you'd want to change

myname = "MONSTERNAME"

hp = 20					// starting hp
maxhp = 20				// maximum hp
atk = 4					// atk
def = 1					// def

act_text = "   * Check"	// text to display on ACT menu
act_map = [				// which ACTs on UI grid are selectable:
	true,	false,		// top row
	false,	false,		// middle
	false,	false		// bottom
]

hurtsound = noone		// sound on hurt. noone means no sound

goldreward_spare = 2	// gold given on spare
goldreward_kill = 2		// gold given on kill, % given on spare when hurt
expreward = 2			// exp given on kill

hpbarwidth = 100		// width of hp bar
hpbaryoff = 0			// y offset of hp bar
hpbarxoff = 0			// x offset of hp bar

lowhpspare = true		// can be spared at low hp?
spareable = false		// spareable? usually set after creation, but whimsun exists


// other

myid = 0				// where i belong in global.mon

turnstage = 0			// part of current turn. for complex attacks

justacted = false		// was ACTed last turn?
lastaction = 0			// last ACT i heard

justhurt = false		// was hurt last turn?
lastdamage = 0			// how much damage taken from last attack
shake = 0				// shudder effect offset
lowhp = false			// has low hp?

away = false			// spared or dead
spared = false			// currently spared
dead = false			// currently dead

// sprite should stay frozen
image_speed = 0