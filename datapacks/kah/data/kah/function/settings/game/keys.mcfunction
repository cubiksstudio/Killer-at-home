function kah:settings/op_check


execute if score *keys help matches 1 run data modify storage settings Keys set value {storage:"lang",nbt:"STno",interpret:true}
execute if score *keys help matches 1 run scoreboard players set *keys help 1

execute if score *keys help matches 0 run data modify storage settings Keys set value {storage:"lang",nbt:"STyes",interpret:true}
execute if score *keys help matches 0 run scoreboard players set *keys help 2

scoreboard players remove *keys help 1
function kah:settings/game/menu