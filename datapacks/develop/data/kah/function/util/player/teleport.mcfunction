scoreboard players add @s tp 1
effect give @s minecraft:unluck 1 1 true
effect give @s minecraft:slowness 1 1 true
execute as @s[nbt=!{SelectedItem:{id:"minecraft:carrot_on_a_stick"}}] run scoreboard players reset @s tp

at @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}]:
    particle minecraft:dust{color:[0.0,0.0,1.0],scale:2} ~ ~1 ~ 0.6 1 0.6 3 10 force
    if score @s tp matches 2:
        scoreboard players set @s tpLast 1
        playsound minecraft:ambient.crimson_forest.mood master @a ~ ~ ~ 20
    unless score @s tpLast matches 1 run scoreboard players reset @s tp
at @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}]:
    particle minecraft:dust{color:[1.0,0.0,0.0],scale:2} ~ ~1 ~ 0.6 1 0.6 3 10 force
    if score @s tp matches 2:
        scoreboard players set @s tpLast 2
        playsound minecraft:ambient.soul_sand_valley.mood master @a ~ ~ ~ 20
    unless score @s tpLast matches 2 run scoreboard players reset @s tp
at @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}]:
    particle minecraft:dust{color:[1.0,1.0,0.0],scale:2} ~ ~1 ~ 0.6 1 0.6 3 10 force
    if score @s tp matches 2:
        scoreboard players set @s tpLast 3
        playsound minecraft:ambient.nether_wastes.mood master @a ~ ~ ~ 20
    unless score @s tpLast matches 3 run scoreboard players reset @s tp
at @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:4}}}}]:
    particle minecraft:dust{color:[1.0,0.0,0.7],scale:2} ~ ~1 ~ 0.6 1 0.6 3 10 force
    if score @s tp matches 2:
        scoreboard players set @s tpLast 4
        playsound minecraft:block.amethyst_cluster.step master @a ~ ~ ~ 20
    unless score @s tpLast matches 4 run scoreboard players reset @s tp

if score @s tp matches 50..:
    as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] run data modify storage minecraft:temp c set value "B"
    as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] run data modify storage minecraft:temp c set value "R"
    as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] run data modify storage minecraft:temp c set value "Y"
    as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:4}}}}] run function kah:util/player/random_tp

    function kah:util/player/tp with storage minecraft:temp
    scoreboard players reset @s tp