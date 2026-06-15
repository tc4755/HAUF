enum TyperID {
	Overworld,
	Story,
	BattleFlavor,
	BattleMenu,
	Large,
	SpeechBubble
}

function dialogue_typersetup(_typer) {
	// default values
	basecolor = c_white
	sounds = []
	typespeed = 1
	shake = 0
	wavespeed = 0
	wave = 0
	
	// set for each typer
	// this is where you should make new typers
	// the first one is default
	switch (_typer) {
		case TyperID.Overworld:
			font = fnt_overworld
			spacingx = 8
			spacingy = 18
			sounds = [snd_talk_generic]
		break
		
		case TyperID.Story:
			font = fnt_overworld
			spacingx = 9
			spacingy = 18
			sounds = [snd_talk_click]
			typespeed = 2
		break
		
		case TyperID.BattleFlavor:
			font = fnt_large
			shake = 0.5005
			spacingx = 16
			spacingy = 32
			sounds = [snd_talk_click]
		break
		case TyperID.BattleMenu:
			font = fnt_large
			shake = 0.5005
			spacingx = 16
			spacingy = 32
		break
		
		case TyperID.Large:
			font = fnt_large
			spacingx = 16
			spacingy = 36
		break
		
		case TyperID.SpeechBubble:
			font = fnt_dotumche
			basecolor = c_black
			wave = 1.5
			wavespeed = 20
			spacingx = 9
			spacingy = 20
		break
	}
}