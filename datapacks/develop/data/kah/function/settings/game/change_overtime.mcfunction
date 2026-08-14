function kah:settings/op_check

execute if score overtime st matches 0:
    data modify storage settings OverTime set value "10:00 "
    scoreboard players set overtime st 601

execute if score overtime st matches 600:
    data modify storage settings OverTime set value "8:00  "
   scoreboard players set overtime st 481

execute if score overtime st matches 480:
    data modify storage settings OverTime set value "6:00  "
    scoreboard players set overtime st 361

execute if score overtime st matches 360:
    data modify storage settings OverTime set value "5:00  "
    scoreboard players set overtime st 301

execute if score overtime st matches 300:
    data modify storage settings OverTime set value "4:00  "
    scoreboard players set overtime st 241

execute if score overtime st matches 240:
    data modify storage settings OverTime set value {text:"3:00  ",color:yellow}
    scoreboard players set overtime st 181

execute if score overtime st matches 180:
    data modify storage settings OverTime set value "2:00  "
    scoreboard players set overtime st 121

execute if score overtime st matches 120 :
    data modify storage settings OverTime set value "1:00  "
    scoreboard players set overtime st 61

execute if score overtime st matches 60:
    data modify storage settings OverTime set value {text:"0:00  ",color:red}
    scoreboard players set overtime st 1


scoreboard players remove overtime st 1
function kah:settings/game/menu