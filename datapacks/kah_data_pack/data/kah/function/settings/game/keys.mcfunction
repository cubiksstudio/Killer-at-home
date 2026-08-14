function kah:settings/op_check
execute if score keys st matches 1 run function kah:settings/game/keys/nested_execute_0
execute if score keys st matches 0 run function kah:settings/game/keys/nested_execute_1
scoreboard players remove keys st 1
function kah:settings/game/menu
