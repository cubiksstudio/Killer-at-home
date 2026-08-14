effect give @s minecraft:glowing 4 255 true
effect give @s minecraft:blindness 10 2 true
effect give @s minecraft:nausea 14 5 true
damage @s 1
playsound minecraft:block.copper_trapdoor.open master @a[team=murder] ~ ~ ~ 10 1
playsound minecraft:block.bamboo.break
execute at @s run kill @n[type=minecraft:item_display, tag=trap4, distance=..1.5]
clear @s player_head
