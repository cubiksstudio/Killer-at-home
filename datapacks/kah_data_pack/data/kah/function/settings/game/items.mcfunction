function kah:settings/op_check
execute if score items st matches 1 run data modify storage settings items set value {storage: "lang", nbt: "STno", interpret: true}
execute if score items st matches 1 run scoreboard players set items st 1
execute if score items st matches 0 run data modify storage settings items set value {storage: "lang", nbt: "STyes", interpret: true}
execute if score items st matches 0 run scoreboard players set items st 2
scoreboard players remove items st 1
function kah:settings/game/menu
