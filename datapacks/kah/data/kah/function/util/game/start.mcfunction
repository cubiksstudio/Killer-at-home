execute if entity @a[team=kids] run team join died @s
execute if entity @a[team=kids] run return 1

scoreboard players set *var infect 0
scoreboard players set @a map 0
scoreboard players set @a vote 0
scoreboard players set *vote timer 200
scoreboard players set *mode vote 1
scoreboard players set *map vote 69
scoreboard players set *game timer -1
data modify storage minecraft:temp color set value {text:"",color:white}

execute store result storage temp map int 1 run scoreboard players get *var map
data modify storage temp cutType set value "start"

tp @a 67.5 -26 -16.5 90 0
execute as @e[tag=Start] run data remove entity @s interaction
tp @a 67.5 -26 -16.5 90 0