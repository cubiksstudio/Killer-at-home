kill @e[tag=smoke]
kill @e[tag=lilsmoke]
kill @e[tag=trap4]
kill @e[tag=trap5]
kill @e[type=minecraft:item_frame,tag=!sky]
kill @e[type=minecraft:item]
kill @e[type=block_display,tag=doorGate]
kill @e[type=minecraft:armor_stand,tag=Trap]
kill @e[type=minecraft:item_display,tag=lock]
kill @e[type=minecraft:interaction,tag=door]


team join lobby @a
clear @a
function kah:traps/clear
spawnpoint @a 73 -19 13 180 0
tp @a 73 -19 13 180 0


execute as @e[tag=finCD0,type=text_display] run data modify entity @s text set value ""
execute as @e[tag=finCD1,type=text_display] run data modify entity @s text set value ""
execute as @e[tag=finCD2,type=text_display] run data modify entity @s text set value ""
execute as @e[tag=finCD3,type=text_display] run data modify entity @s text set value ""


scoreboard players operation *pgame timer = *postGame timer
scoreboard players add *pgame timer 20

scoreboard players operation *mgame timer = *pgame timer
scoreboard players operation *mgame timer /= *1200 timer

scoreboard players operation *pgame timer /= *20 timer
scoreboard players operation *pgame timer %= *60 timer

scoreboard players operation *sgame timer = *pgame timer
scoreboard players operation *sgame timer /= *10 timer

scoreboard players operation *sgame2 timer = *pgame timer
scoreboard players operation *sgame2 timer %= *10 timer

tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @a ""
tellraw @a {storage:"lang",nbt:"gameEnd",interpret:true}
tellraw @a {storage:"temp",nbt:"reason",interpret:true}
tellraw @a "#| -------------------------"
tellraw @a {storage:"lang",nbt:"stat",interpret:true}
tellraw @a "#| -------------------------"
tellraw @a ["#| == Игроки: ",{score:{objective:"plr",name:"*kids"},color:"green"},"/",{score:{objective:"plr",name:"*max"},color:"green"}," | ",{score:{objective:"plr",name:"*murder"},color:"dark_red"}]
tellraw @a ["#| == Длительность: ",{score:{objective:"timer",name:"*mgame"}},":",{score:{objective:"timer",name:"*sgame"}},{score:{objective:"timer",name:"*sgame2"}}]
tellraw @a ["#| == Карта: ",{storage:"minecraft:temp",nbt:"mapName",interpret:true}]
tellraw @a ["#| == Режим: ",{storage:"minecraft:temp",nbt:"gamemode",interpret:true}]
tellraw @a ""

#| ==== Игра закончена! ==== 
#|   == Маньяк победил! ==
#|---------------------------
#| ====== Статистика ======
#|---------------------------
#| == Игроки: 1 / 3 | 2
#| == Длительность: 3:3
#| == Карта: Крутая
#| == Режим: Прятки