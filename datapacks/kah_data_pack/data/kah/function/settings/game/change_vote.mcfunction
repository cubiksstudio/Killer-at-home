function kah:settings/op_check
execute if score voteTime st matches 25 run function kah:settings/game/change_vote/nested_execute_0
execute if score voteTime st matches 5 run function kah:settings/game/change_vote/nested_execute_1
execute if score voteTime st matches 7 run function kah:settings/game/change_vote/nested_execute_2
execute if score voteTime st matches 10 run function kah:settings/game/change_vote/nested_execute_3
execute if score voteTime st matches 12 run function kah:settings/game/change_vote/nested_execute_4
execute if score voteTime st matches 15 run function kah:settings/game/change_vote/nested_execute_5
execute if score voteTime st matches 20 run function kah:settings/game/change_vote/nested_execute_6
scoreboard players remove voteTime st 1
function kah:settings/game/menu
