function kah:settings/op_check


execute if score *items help matches 1 run data modify storage settings items set value {storage:"lang",nbt:"STno",interpret:true}
execute if score *items help matches 1 run scoreboard players set *items help 1

execute if score *items help matches 0 run data modify storage settings items set value {storage:"lang",nbt:"STyes",interpret:true}
execute if score *items help matches 0 run scoreboard players set *items help 2

scoreboard players remove *items help 1
function kah:settings/game/menu