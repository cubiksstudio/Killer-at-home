execute store result score temp main run data get storage minecraft:parkour count
scoreboard players add temp main 1
execute store result storage parkour count int 1 run scoreboard players get temp main

$data modify storage minecraft:parkour list append value $(name)