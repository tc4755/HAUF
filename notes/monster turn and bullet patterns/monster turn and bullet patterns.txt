# Monster turn and bullet patterns

## Creating new bullets

Bullets are stored in the `/bullets/` folder.  
To create one, you can either duplicate one of the existing ones
(not obj_blt__parent),  
or make one a child of `obj_blt__parent`, or even another bullet.  
Start its name with `obj_blt_`.


## Creating a new pattern

You will usually want a full pattern of bullets to appear.  
To do this, create a new object. It doesn't need a parent.
Start its name with `obj_bltptn_`.  
You will have to figure out how to make the pattern yourself,
but it should usually involve creating bullets.


## Making a monster use a pattern on turn start

This usually happens in Alarm 1 (which is explained in the Monsters page).  
Usually you would make them do this in if `(!away) { ... ` 
    , or even `if (!dead) { ... `

Simply make a pattern object wherever you want and it will do its thing