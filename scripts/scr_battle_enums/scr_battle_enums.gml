/**********************************************
*			~ add your battles here ~		  *
**********************************************/
enum EncounterID {
	NobodyCame,
	TestEncounter,
	QuickEncounterTest
}


// less important
// but they have useful documentation

enum BattleState {
	Outside,		// outside of battle
	
	Buttons,		// fight, act, item, mercy
	FightMonSelect,
	ActMonSelect,
	Mercy,
	FightQte,
	ActSelect,
	ItemSelect,
	
	Dialogue,		// dialogue usually after ACTing. anywhere else requires hardcoding
	MonTalking,		// monster speech bubbles, after confirming goes to MonTurn
	MonTurn,		// monster turn, highly flexible
	MonTurnEnd,		// monster turn end, exists solely for the box transition
	
	Fleeing,
	Victory,
	GameOver
}

enum SoulMode {
	Red,
	Blue,
	Green,
	Purple,
	Yellow
}

enum BulletType {
	White,	// normal
	Green,	// heal
	Gray,	// does nothing
	Blue,	// don't move
	Orange,	// move
	Yellow	// shoot to trigger user event 1
}