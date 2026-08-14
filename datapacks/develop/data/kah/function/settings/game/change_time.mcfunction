function kah:settings/op_check

execute if score maxGame st matches 480:
    data modify storage settings MaxTime set value "20:00 "
    scoreboard players set maxGame st 1201

execute if score maxGame st matches 1200:
    data modify storage settings MaxTime set value "17:00 "
    scoreboard players set maxGame st 1021

execute if score maxGame st matches 1020:
    data modify storage settings MaxTime set value "15:00 "
    scoreboard players set maxGame st 901

execute if score maxGame st matches 900:
    data modify storage settings MaxTime set value {text:"13:00 ",color:yellow}
    scoreboard players set maxGame st 781

execute if score maxGame st matches 780:
    data modify storage settings MaxTime set value "10:00 "
    scoreboard players set maxGame st 601

execute if score maxGame st matches 600:
    data modify storage settings MaxTime set value "8:00  "
    scoreboard players set maxGame st 481


scoreboard players remove maxGame st 1
function kah:settings/game/menu