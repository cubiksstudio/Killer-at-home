function kah:settings/op_check
execute if score overtime st matches 0 run function kah:settings/game/change_overtime/nested_execute_0
execute if score overtime st matches 600 run function kah:settings/game/change_overtime/nested_execute_1
execute if score overtime st matches 480 run function kah:settings/game/change_overtime/nested_execute_2
execute if score overtime st matches 360 run function kah:settings/game/change_overtime/nested_execute_3
execute if score overtime st matches 300 run function kah:settings/game/change_overtime/nested_execute_4
execute if score overtime st matches 240 run function kah:settings/game/change_overtime/nested_execute_5
execute if score overtime st matches 180 run function kah:settings/game/change_overtime/nested_execute_6
execute if score overtime st matches 120 run function kah:settings/game/change_overtime/nested_execute_7
execute if score overtime st matches 60 run function kah:settings/game/change_overtime/nested_execute_8
scoreboard players remove overtime st 1
function kah:settings/game/menu
