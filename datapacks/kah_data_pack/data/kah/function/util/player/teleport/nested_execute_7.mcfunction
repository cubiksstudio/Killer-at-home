particle minecraft:dust{color: [1.0d, 0.0d, 0.7d], scale: 2} ~ ~1 ~ 0.6 1 0.6 3 10 force
execute if score @s tp matches 2 run function kah:util/player/teleport/nested_execute_6
execute unless score @s tpLast matches 4 run scoreboard players reset @s tp
