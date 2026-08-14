function kah:settings/op_check
execute if score items st matches 1 run function kah:settings/game/items/nested_execute_0
execute if score items st matches 0 run function kah:settings/game/items/nested_execute_1
scoreboard players remove items st 1
function kah:settings/game/menu
