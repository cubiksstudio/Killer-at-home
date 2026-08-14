attribute @s minecraft:scale base set 0.65
attribute @s minecraft:movement_speed base set 0.122
attribute @s minecraft:sneaking_speed base set 0.112
attribute @s minecraft:max_health base set 20
attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:attack_knockback base set 0
attribute @s minecraft:sneaking_speed base set 0.75
execute if entity @s[scores={krole=1}] run attribute @s minecraft:max_health base set 60
execute if entity @s[scores={krole=2}] run attribute @s minecraft:max_health base set 24
execute if entity @s[scores={krole=3}] run function kah:gameloop/role_select/nested_execute_1
