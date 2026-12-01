## engine demo version history

## prerelease
- 0.0.1.0 - first release version
	- 0.0.1.1
		- fixed bug where the toy knife would temporarily disappear after being
		interacted with but not grabbed

- 0.0.2
	- 0.0.2.0
		- minor stuff:
			- releasing left key while holding up and right will cause the player to
			correctly face up instead of right
			- fixed interact buffer softlock
			- sound tag
		- settings menu is now data-driven, added volume controls
		- when switching menu, previous battle menu now shows for a single frame,
		like undertale
		- shopkeepers now have talking sprites
		- in-battle speech bubbles are now undertale style
		- you can now run while frisk dancing
		- froggit npc changes
		- separated reward amounts for spare and gold
	
	- 0.0.2.1
		- fixed faded ribbon description going off box
		- removed press S to do dust anim debug keybinds
		- contact NPCs move you back now
		- quit in reset screen
		- esc immediately closes in naming screen - ut accurate
	
- 0.0.3
	- 0.0.3.0
		- fixed battle room persistence causing unreachable jank
		- adjust position of newline in faded ribbon desc
		- added shop label color
		- added a talk to the shopkeeper that uses it
		- fixed backspace button in naming screen being broken
		- fixed bandage not working properly
		- fixed game over screen playing overworld music
		- fixed oversight where pressing esc in debugger while in the
		start menu would close the game
		- add "LOADING..." text to loading screen (on most pcs this won't be visible)
		- press x to go back in config menu
		- made the doors in the demo as janky as the ones in undertale
		- made c skipping better
		- added a sprite to loader object (this does nothing)
		- changed battle theme
		- testmonster dialogue fixes
		- writer relies less on buggy global variables
		- fixed bug where you could skip the battle flavor text, leading to weird
		behavior
		- intro story sequence and "PRESS Z OR ENTER" screen
		- add instructions
		- flowey diorama
		
	- 0.0.3.1
		- add a shut up command to debugger
		- fix bug letting you select empty slots in item menu
		- fix flee animation stopping midway
		- make the No button in naming screen actually work
		- NEXT exp display is ut accurate now
		- fixed line height for battle flavor text and dialogue
		- change testmonster's check desc
		- make it easier to exit debugger when pressing esc would instantly
		close the game
		- fix bug that let you move in menu by pressing Z and X at the same time
		- add sticky wall pushing for extra accuracy
		- add facing sprite delay to global.feature
		- fix: when moving up into a wall while walking into an npc that's left or
		  right to you, and trying to frisk dance, you now look down instead of up
	
- 0.0.4
	- 0.0.4.0
		- fixed pressing Z and X in the cell menu causing punch card
		- change default shake style to diagonal
		- ball
		- screenshot tip
		- change screenshot naming
		- updated battle theme
		- fixed menu disappearing when quickly exiting act/fight menus with over 3
		  monsters
		- fixed shop messages being skippable when they shouldn't be
		- fix autoskip text tag
		- make the game not crash when doing negative damage
		- add speed glitch and demonstrate it in map
		- handle item out of range error
		- add generic sign npc
		- position markers
		- boxsize fill function
		- make facing global
		- game over music
		- ut accuracy: make pressing up or down on won/fleeing screens play sounds

- 0.0.90
	- 0.0.90.0
		- rewrite writers
		- add new text tags:
			- shake, wave, rainbow
			- skip, toggleskip, addskips
		- rearrange files for easier mapping
		- add generic readable npc
		- more intuitive marker sprite
		- make battle transition set interacting
		- make doors set persistent for current room too
		- add tile animator and demonstrate it
		- add collidable prop object
		- add solid parent
		- make npc interaction more accurate
		- completely change diagonal collision handling
		- fix ruins tileset
		- fix bug where an old writer might not be destroyed when pressing really fast
		- fixed buying in shops
		- fix possible crashes with battle speech bubbles
		- add an HP bar x offset variable to monster objects
		- fix an offset with shuddering on monsters
		- make positioning of damage numbers more accurate
		- remove a completely redundant line
		- make it easier to create obj_battle_indicator
		- un-hardcode items
		- separate soul visibility from x (this may backfire)