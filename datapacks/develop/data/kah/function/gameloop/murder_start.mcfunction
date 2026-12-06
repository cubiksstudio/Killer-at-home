attribute @s minecraft:scale base reset
tag @s remove newMurder

item replace entity @s hotbar.0 from block 75 -13 6 container.26

#Зельевар
unless score infect main matches 1:
    if entity @s[scores={mrole=1}]:
        scoreboard players set count main 6
        as @a[team=kids] scoreboard players add count main 2
        item replace entity @s hotbar.1 from block 74 -13 6 container.1 kah:set_count
        scoreboard players set count main 3
        as @a[team=kids] scoreboard players add count main 1
        item replace entity @s hotbar.2 from block 74 -13 6 container.7 kah:set_count
        item replace entity @s hotbar.3 from block 74 -13 6 container.8 kah:set_count
        item replace entity @s hotbar.4 from block 74 -13 6 container.9 kah:set_count

    #ниндзя
    if entity @s[scores={mrole=2}]:
        scoreboard players set count main 3
        item replace entity @s hotbar.1 from block 74 -13 6 container.4 kah:set_count
        scoreboard players set count main 7
        item replace entity @s hotbar.2 from block 74 -13 6 container.5 kah:set_count
        scoreboard players set count main 6
        as @a[team=kids] scoreboard players add count main 3
        item replace entity @s hotbar.3 from block 74 -13 6 container.2 kah:set_count

    #мастер
    if entity @s[scores={mrole=3}]:
        execute store result score count main run random value 5..40
        item replace entity @s hotbar.1 from block 74 -13 6 container.1 kah:set_count
        execute store result score count main run random value 7..64
        item replace entity @s hotbar.2 from block 74 -13 6 container.3 kah:set_count
        execute store result score count main run random value 1..64
        item replace entity @s hotbar.3 from block 74 -13 6 container.2 kah:set_count
        item replace entity @s hotbar.8 from block 74 -13 6 container.13

    #чарун
    if entity @s[scores={mrole=4}]:
        scoreboard players set count main 10
        as @a[team=kids] scoreboard players add count main 2
        item replace entity @s hotbar.1 from block 74 -13 6 container.0 kah:set_count
        scoreboard players set count main 12
        as @a[team=kids] scoreboard players add count main 1
        item replace entity @s hotbar.2 from block 74 -13 6 container.6 kah:set_count
        item replace entity @s hotbar.6 from block 74 -13 6 container.10
        item replace entity @s hotbar.7 from block 74 -13 6 container.11
        item replace entity @s hotbar.8 from block 74 -13 6 container.12


data modify storage minecraft:temp type set value "Murder"
function kah:util/player/teleport_to_spawn with storage minecraft:temp