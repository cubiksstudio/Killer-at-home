scoreboard players operation postGame timer = *maxGame timer
scoreboard players operation *postGame timer -= *game timer

scoreboard players set *game timer -1
scoreboard players set *vote timer -1
scoreboard players set *escape map 0

scoreboard players set *kids plr 0
execute as @a[team=kids] run scoreboard players add *kids plr 1
scoreboard players set *murder plr 0
execute as @a[team=murder] run scoreboard players add *murder plr 1

execute if score *var win matches 0 run data modify storage temp reason set from storage lang kidsWon
execute if score *var win matches 1 run data modify storage temp reason set from storage lang killerWon
execute if score *var win matches 2 run data modify storage temp reason set from storage lang killerLeft
execute if score *var win matches 3 run data modify storage temp reason set from storage lang timeOut
execute if score *var win matches -1 run data modify storage temp reason set from storage lang opEnd

function kah:util/map_name with storage temp
execute as @e[tag=finCD0,type=text_display] run data modify entity @s text set value {storage:"minecraft:lang",nbt:"CDKillerWon",interpret:true}
execute as @e[tag=finCD0,type=text_display] if score *var win matches 0 run data modify entity @s text set value {storage:"minecraft:lang",nbt:"CDKidsWon",interpret:true}
execute as @e[tag=finCD1,type=text_display] run data modify entity @s text set value {storage:"minecraft:temp",nbt:"mapName",interpret:true}
execute as @e[tag=finCD2,type=text_display] run data modify entity @s text set value {storage:"minecraft:temp",nbt:"gamemode",interpret:true}
execute as @e[tag=finCD3,type=text_display] run data modify entity @s text set value ["",{score:{objective:"plr",name:"*kids"},color:"green"},"/",{score:{objective:"plr",name:"*max"},color:"green"}," | ",{score:{objective:"plr",name:"*murder"},color:"dark_red"}]

execute if score *var win matches 1 run data modify storage temp cutType set value "killer"
execute if score *var win matches 3 run data modify storage temp cutType set value "killer"
execute if score *var win matches 0 run data modify storage temp cutType set value "kids"

execute if score *var win matches 0..1 run function kah:cutscene/map_cutscene with storage temp
execute if score *var win matches 3 run function kah:cutscene/map_cutscene with storage temp
execute if score *var win matches -1 run function kah:util/game/end_log
execute if score *var win matches 2 run function kah:util/game/end_log