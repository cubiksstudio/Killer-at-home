$setblock ~ ~ ~ $(t)_door[half=lower,facing=$(f),hinge=$(h)] destroy
$setblock ~ ~1 ~ $(t)_door[half=upper,facing=$(f)]
$execute if data entity @s data.td run setblock ~ ~2 ~ $(t)_trapdoor[half=top,facing=$(f),open=true]
