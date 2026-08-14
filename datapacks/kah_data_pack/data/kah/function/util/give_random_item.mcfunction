execute store result score rand main run random value 1..100
$execute if score rand main matches 1..24 run item replace entity @s $(slot) from block 75 -13 6 container.21
$execute if score rand main matches 25..48 run item replace entity @s $(slot) from block 75 -13 6 container.22
$execute if score rand main matches 49..72 run item replace entity @s $(slot) from block 75 -13 6 container.23
$execute if score rand main matches 73..96 run item replace entity @s $(slot) from block 75 -13 6 container.24
execute if score rand main matches 97 run scoreboard players set count main 5
execute if score rand main matches 98 run scoreboard players set count main 5
$execute if score rand main matches 99 run item replace entity @s $(slot) from block 75 -13 6 container.25
$execute if score rand main matches 100 run item replace entity @s $(slot) from block 75 -13 6 container.20
