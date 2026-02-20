function kah:settings/op_check


execute if score *start help matches 1 run data modify storage settings Start set value {storage:"lang",nbt:"STno",interpret:true}
execute if score *start help matches 1 run scoreboard players set *start help 1

execute if score *start help matches 0 run data modify storage settings Start set value {storage:"lang",nbt:"STyes",interpret:true}
execute if score *start help matches 0 run scoreboard players set *start help 2

scoreboard players remove *start help 1
function kah:settings/game/menu