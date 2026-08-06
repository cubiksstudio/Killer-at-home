attribute @s minecraft:movement_speed base set 0
attribute @s minecraft:jump_strength base set 0
scoreboard players set @s timer 120
effect give @s minecraft:glowing 6 255 true
playsound minecraft:block.copper_trapdoor.open master @a ~ ~ ~ 10 1
damage @s 2
playsound minecraft:block.bamboo.break
execute at @s run kill @n[type=minecraft:armor_stand,tag=Trap,distance=..1.5]
clear @s player_head