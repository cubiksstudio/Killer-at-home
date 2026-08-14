particle minecraft:dust{color: [1.0d, 1.0d, 0.0d], scale: 2} ~ ~1 ~ 0.6 1 0.6 3 10 force
execute if score @s tp matches 2 run function kah:util/player/teleport/nested_execute_4
execute unless score @s tpLast matches 3 run scoreboard players reset @s tp
