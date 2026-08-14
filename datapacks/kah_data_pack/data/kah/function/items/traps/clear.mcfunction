attribute @s minecraft:jump_strength base reset
attribute @s minecraft:movement_speed base set 0.115
execute if entity @s[scores={role=3}] run attribute @s minecraft:movement_speed base set 0.143
