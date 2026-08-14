store result score rand main run random value 1..100



#хилл
$execute if score rand main matches 1..24 run item replace entity @s $(slot) from block 75 -13 6 container.21

#скорость
$execute if score rand main matches 25..48 run item replace entity @s $(slot) from block 75 -13 6 container.22

#камень
$execute if score rand main matches 49..72 run item replace entity @s $(slot) from block 75 -13 6 container.23

#печенька
$execute if score rand main matches 73..96 run item replace entity @s $(slot) from block 75 -13 6 container.24

#мегахил
execute if score rand main matches 97:
    scoreboard players set count main 5
    $item replace entity @s $(slot) from block 75 -13 6 container.21 kah:set_count

#мегакамни
execute if score rand main matches 98:
    scoreboard players set count main 5
    $item replace entity @s $(slot) from block 75 -13 6 container.23 kah:set_count

#меч
$execute if score rand main matches 99 run item replace entity @s $(slot) from block 75 -13 6 container.25

#ракушка
$execute if score rand main matches 100 run item replace entity @s $(slot) from block 75 -13 6 container.20