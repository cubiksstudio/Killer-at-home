function kah:settings/op_check

execute if score *maxGame timer matches 9600 run data modify storage settings MaxTime set value "20:00"
execute if score *maxGame timer matches 9600 run scoreboard players set *maxGame timer 24001

execute if score *maxGame timer matches 24000 run data modify storage settings MaxTime set value "17:00"
execute if score *maxGame timer matches 24000 run scoreboard players set *maxGame timer 20401

execute if score *maxGame timer matches 20400 run data modify storage settings MaxTime set value "15:00"
execute if score *maxGame timer matches 20400 run scoreboard players set *maxGame timer 18001

execute if score *maxGame timer matches 18000 run data modify storage settings MaxTime set value {text:"13:00",color:yellow}
execute if score *maxGame timer matches 18000 run scoreboard players set *maxGame timer 15601

execute if score *maxGame timer matches 15600 run data modify storage settings MaxTime set value "10:00"
execute if score *maxGame timer matches 15600 run scoreboard players set *maxGame timer 12001

execute if score *maxGame timer matches 12000 run data modify storage settings MaxTime set value "8:00"
execute if score *maxGame timer matches 12000 run scoreboard players set *maxGame timer 9601


scoreboard players remove *maxGame timer 1
function kah:settings/game/menu