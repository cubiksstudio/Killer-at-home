effect give @s minecraft:slowness 6 1 true
attribute @s minecraft:jump_strength base set 0
scoreboard players set @s timer 120
playsound minecraft:block.copper_trapdoor.open master @a ~ ~ ~ 10 1
playsound minecraft:block.bamboo.break
execute at @s run kill @n[type=minecraft:armor_stand,tag=trap5,distance=..1.5]
clear @s player_head