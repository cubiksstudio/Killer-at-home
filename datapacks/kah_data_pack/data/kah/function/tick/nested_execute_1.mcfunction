execute if score stage main matches 0..2 run tp @s 73 -19 13 180 0
execute if score stage main matches 3 run function kah:tick/nested_execute_0
execute if score stage main matches 4.. run team join died @s
scoreboard players operation @s round = round main
