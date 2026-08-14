effect give @s minecraft:slowness 6 1 true
attribute @s minecraft:jump_strength base set 0
effect give @s minecraft:unluck 6 0 true
playsound minecraft:block.copper_trapdoor.open master @a ~ ~ ~ 10 1
playsound minecraft:block.bamboo.break
execute at @s run kill @n[type=minecraft:item_display, tag=trap5, distance=..1.5]
clear @s player_head
