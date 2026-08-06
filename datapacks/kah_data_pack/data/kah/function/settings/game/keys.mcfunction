function kah:settings/op_check
execute if score keys st matches 1 run data modify storage settings Keys set value {storage: "lang", nbt: "STno", interpret: true}
execute if score keys st matches 1 run scoreboard players set keys st 1
execute if score keys st matches 0 run data modify storage settings Keys set value {storage: "lang", nbt: "STyes", interpret: true}
execute if score keys st matches 0 run scoreboard players set keys st 2
scoreboard players remove keys st 1
function kah:settings/game/menu
