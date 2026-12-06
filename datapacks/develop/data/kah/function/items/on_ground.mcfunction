if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{Trap:2}}}}]:      
    summon minecraft:marker ~ ~1.5 ~ {Tags:["smoke","trap"]}
    playsound minecraft:block.snow.place master @a ~ ~2 ~ 2 1
    data remove entity @s Item
    kill @s
if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{Trap:3}}}}]:      
    summon minecraft:marker ~ ~1.5 ~ {Tags:["lilsmoke","trap"]}
    playsound minecraft:block.snow.place master @a ~ ~2 ~ 2 1
    data remove entity @s Item
    kill @s
if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{Trap:4}}}}]:      
    summon minecraft:item_display ~ ~ ~ {Tags:["trap4","trap"]}
    playsound minecraft:block.snow.place master @a ~ ~0.5 ~ 2 1
    data remove entity @s Item
    kill @s

if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{Trap:1}}}}] unless entity @e[tag=noCap,distance=..2]  run function kah:items/make_trap with entity @s
if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{Trap:5}}}}] unless entity @e[tag=noCap,distance=..2]  run function kah:items/make_trap with entity @s

if entity @s[nbt={Item:{components:{"minecraft:custom_data":{trash:1}}}}] at @s:
        if entity @e[tag=trapB,distance=..2]:
            as @e[tag=trapB,limit=5,sort=nearest,distance=..2]:
                execute at @s run playsound minecraft:block.copper_trapdoor.open master @a ~ ~ ~
                kill @s
                kill @n[type=interaction,tag=itemInteraction]
            data remove entity @s Item
            kill @s

function kah:items/make_display with entity @s