function kah:settings/op_check
execute if score maxGame st matches 480 run function kah:settings/game/change_time/nested_execute_0
execute if score maxGame st matches 1200 run function kah:settings/game/change_time/nested_execute_1
execute if score maxGame st matches 1020 run function kah:settings/game/change_time/nested_execute_2
execute if score maxGame st matches 900 run function kah:settings/game/change_time/nested_execute_3
execute if score maxGame st matches 780 run function kah:settings/game/change_time/nested_execute_4
execute if score maxGame st matches 600 run function kah:settings/game/change_time/nested_execute_5
scoreboard players remove maxGame st 1
function kah:settings/game/menu
