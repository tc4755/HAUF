# Dialogue system

global.msg will be very relevant here.

## Example of writing dialogue
```gml
global.msg = [
	"* Normal dialogue",
	"\\FT0* My child,^1 I am doing a&  \"default face.\""
]
```
In some objects' Create event, mymsg will be used instead of global.msg

The confusing characters are explained at Text formatting


## Creating the dialogue

Use `dialogue_create()` if it's in overworld. In battle do:
```gml
global.battlestate = BattleState.Dialogue
nextstate = BattleState.Montalking // or whatever other state you want
obj_battle_controller.statejustchanged = true
```
If you just want a writer with no box, create obj_dialogue_writer. This object still depends on global.msg


## Text formatting

This uses case-sensitive formatting tags.  
A relevant script is /scripts/dialogue/scr_dialogue_escapecode.
Here is a table of the tags:

| Tag    | Usage                                                                                                  |
|--------|--------------------------------------------------------------------------------------------------------|
| \      | Gamemaker-specific. Use `\"` to make a quote symbol                                                    |
| &      | Newline. If your dialogue has asterisks and the new line doesn't start with one, put 2 spaces after it |
| ^[1-9] | Delay for interval, usually 1                                                                          |
| \\c    | Set text color. Available colors are defined in global.textcolor. Invalid sets back to default.        |
| \\i    | Draws an icon. Icon codes are defined in dialogue_drawicons                                         |
| \\F    | Set dialogue faceplate. Faces are defined at `/sprites/dialogue/face` as `spr_face_[ID]`               |
| \\?    | Start choicer. Automatically skips to end of message.                                                  |
| %      | Enable/disable text skipping                                                                           |
| %%     | Skip current dialogue message                                                                          |



## Typers

Typers are presets that change various properties of the writer.
You can easily create a new typer at `/scripts/dialogue/scr_dialogue_typersetup `