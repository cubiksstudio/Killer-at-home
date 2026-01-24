scoreboard players set @a furmur 0
scoreboard players set *game timer -1
scoreboard players set *vote timer -1
scoreboard players set *escape map 0
kill @e[tag=smoke]
kill @e[tag=lilsmoke]
kill @e[tag=trap4]
kill @e[tag=trap5]
team leave @a
tp @a 73 -19 13 180 0
kill @e[type=minecraft:item_frame,tag=!sky]
kill @e[type=minecraft:item]
function kah:traps/clear
kill @e[type=block_display,tag=doorGate]
kill @e[type=minecraft:armor_stand,tag=Trap]
kill @e[type=minecraft:item_display,tag=lock]
clear @a
kill @e[type=minecraft:interaction,tag=door]
team join lobby @a
spawnpoint @a 73 -19 13 180 0



execute if score *var win matches 0 run data modify storage temp reason set from storage lang kidsWon
execute if score *var win matches 1 run data modify storage temp reason set from storage lang killerWon
execute if score *var win matches 2 run data modify storage temp reason set from storage lang killerLeft
execute if score *var win matches 3 run data modify storage temp reason set from storage lang timeOut
execute if score *var win matches -1 run data modify storage temp reason set from storage lang opEnd





tellraw @a ""
tellraw @a {"storage":"lang","nbt":"gameEnd","interpret":true}
tellraw @a {"storage":"temp","nbt":"reason","interpret":true}
tellraw @a {text:"-----------------------------------------------------",color:gray}
tellraw @a {text:" "}
tellraw @a ""