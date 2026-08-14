execute if entity @s[team=murder] on target if entity @s[team=kids] run return fail
execute if entity @s[team=kids] on target if entity @s[team=murder] run return fail

at @s  run tag @n[type=item_display,tag=itemDisplay] add pickingUp

on target at @s run function kah:items/summon with entity @n[type=item_display,tag=pickingUp]

kill @n[type=item_display,tag=pickingUp]
kill @s