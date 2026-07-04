# The overworld

Overworld? ... Underworld??  
(ow stands for overworld)


## Rooms
Overworld areas are located at /rooms/overworld/.  
Create them by duplicating any of the rooms there.

To add things, drag objects from the Asset Browser into the rooms.

Use layers to group things. They don't really do anything in game.


## NPCs and interactables
You can find these at `/objects/npc/`.

There are 2 base NPCs:  
`obj_ownpc__base`, which has no collision, and  
`obj_ownpc__solid`, which does.

Make your own NPCs children of either of these objects, or duplicate a pre-existing one.

You should start their names with obj_ownpc_.

## Other overworld objects
These are important. You will find them at /objects/basic/. Here is a list of them:

- `obj_mainchara` - The main controllable character.

* `obj_door` - It's a door. To edit:  
    - In the room editor, double click on the door, then click Variables:  
    - targetroom: Drag a Room asset into its Value slot.  
    - changepos: Set to false to maintain default position.  
    - targetx, targety: If changepos is true, position the player with these values
	- markerid: The marker ID to target. Defaults to blank.

- `obj_ow_marker` - A position marker.  
	- markerid: The ID of this marker.
		- If it matches the current targeted marker ID,
		  the mainchara will be placed there.

* `obj_ownpc_savepoint` - A save point. Its dialogue can be changed.  
    - To change it, double click, go to Creation code, and set mymsg like
        ```gml
            mymsg = ["* Abcdefg"]
        ```