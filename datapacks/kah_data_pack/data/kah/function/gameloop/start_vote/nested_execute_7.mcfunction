scoreboard players set vote main 0
scoreboard players operation voteMax main = vote0 main
execute if score vote1 main > voteMax main run function kah:gameloop/start_vote/nested_execute_0
execute if score vote2 main > voteMax main run function kah:gameloop/start_vote/nested_execute_1
execute if score vote3 main > voteMax main run function kah:gameloop/start_vote/nested_execute_2
execute if score vote4 main > voteMax main run function kah:gameloop/start_vote/nested_execute_3
execute if score vote5 main > voteMax main run function kah:gameloop/start_vote/nested_execute_4
execute if score vote6 main > voteMax main run function kah:gameloop/start_vote/nested_execute_5
execute if score vote7 main > voteMax main run function kah:gameloop/start_vote/nested_execute_6
scoreboard players operation gamemode main = vote main
function kah:gameloop/role_select_start
effect clear @a minecraft:invisibility
execute as @e[type=minecraft:text_display, tag=gamemodeVote] run data modify entity @s[type=minecraft:text_display] see_through set value false
