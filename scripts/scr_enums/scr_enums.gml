// engine

#macro c_lightblue #0ec0fd
#macro c_pink #ffbbd4

enum Facing {
	Down,
	Right,
	Up,
	Left
}

// shop

enum ShopState {
	Main,		// options buy, sell, talk, exit
	Buy,		// buy menu
	BuyPrompt,	// do you want to buy this?
	Talk,		// talk menu
	Dialogue,	// general dialogue
    Exiting,    // room exit transition
}