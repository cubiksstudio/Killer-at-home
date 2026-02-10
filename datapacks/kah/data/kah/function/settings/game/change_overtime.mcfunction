function kah:settings/op_check

execute if score *overtime timer matches 0 run data modify storage settings OverTime set value "10:00"
execute if score *overtime timer matches 0 run scoreboard players set *overtime timer 12001

execute if score *overtime timer matches 12000 run data modify storage settings OverTime set value "8:00"
execute if score *overtime timer matches 12000 run scoreboard players set *overtime timer 9601

execute if score *overtime timer matches 9600 run data modify storage settings OverTime set value "6:00"
execute if score *overtime timer matches 9600 run scoreboard players set *overtime timer 7201

execute if score *overtime timer matches 7200 run data modify storage settings OverTime set value "5:00"
execute if score *overtime timer matches 7200 run scoreboard players set *overtime timer 6001

execute if score *overtime timer matches 6000 run data modify storage settings OverTime set value "4:00"
execute if score *overtime timer matches 6000 run scoreboard players set *overtime timer 4801

execute if score *overtime timer matches 4800 run data modify storage settings OverTime set value {text:"3:00",color:yellow}
execute if score *overtime timer matches 4800 run scoreboard players set *overtime timer 3601

execute if score *overtime timer matches 3600 run data modify storage settings OverTime set value "2:00"
execute if score *overtime timer matches 3600 run scoreboard players set *overtime timer 2401

execute if score *overtime timer matches 2400 run data modify storage settings OverTime set value "1:00"
execute if score *overtime timer matches 2400 run scoreboard players set *overtime timer 1201

execute if score *overtime timer matches 1200 run data modify storage settings OverTime set value {text:"0:00",color:red}
execute if score *overtime timer matches 1200 run scoreboard players set *overtime timer 1


scoreboard players remove *overtime timer 1
function kah:settings/game/menu