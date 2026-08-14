attribute @s minecraft:max_health base set 20
attribute @s minecraft:attack_damage base reset
execute if entity @s[scores={mrole=2}] run attribute @s minecraft:movement_speed base set 0.138
execute if entity @s[scores={mrole=4}] run attribute @s minecraft:movement_speed base set 0.131
