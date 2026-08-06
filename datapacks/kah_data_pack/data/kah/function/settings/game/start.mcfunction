function kah:settings/op_check
execute if score start st matches 1 run function kah:settings/game/start/nested_execute_0
execute if score start st matches 0 run function kah:settings/game/start/nested_execute_1
scoreboard players remove start st 1
function kah:settings/game/menu
