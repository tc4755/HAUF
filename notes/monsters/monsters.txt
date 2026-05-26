# Monsters
Monsters are objects, making them easy to edit.  
They live at `/objects/battle/monster`.

## Creating them
This is easy, duplicate a monster and edit it. @obj_battlemon_testmonster is a good base.  
Most of their behaviour is in their object because they are living beings.

## Changing their appearance
You can either use a pre-existing sprite or create a new one.

* Creating a new sprite
    1. Create a new sprite at `/sprites/battle/monster/`
    2. Set the origin (dropdown at top right) to Bottom Center
    3. First frame is normal, second is for hurt/spared, third is for dust animation  
        - I might make this more flexible later on.

- Using your new (or pre-existing) sprite
    1. Open your monster object in the Workspace
    2. Drag your sprite into its Sprite section


## Events
Monsters have a lot of events. A list of them and how to use them:

| Event          | How to use                                         |
| -------------- | -------------------------------------------------- |
| Create         | Setting up stats                                   |
| Alarm 0        | Speech bubble                                      |
| Alarm 1        | Turn start and bullet patterns                     |
| User Event 0   | Defining ACT options. These are formattable text   |
| User Event 1   | Responding to ACTs                                 |

There are other events but these are most relevant.  
They all have brief descriptions in `obj_battlemon__base` if you want to use them.