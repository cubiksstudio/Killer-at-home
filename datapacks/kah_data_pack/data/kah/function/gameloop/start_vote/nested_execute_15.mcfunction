scoreboard players set vote main 0
scoreboard players operation voteMax main = vote0 main
execute if score vote1 main > voteMax main run function kah:gameloop/start_vote/nested_execute_8
execute if score vote2 main > voteMax main run function kah:gameloop/start_vote/nested_execute_9
execute if score vote3 main > voteMax main run function kah:gameloop/start_vote/nested_execute_10
execute if score vote4 main > voteMax main run function kah:gameloop/start_vote/nested_execute_11
execute if score vote5 main > voteMax main run function kah:gameloop/start_vote/nested_execute_12
execute if score vote6 main > voteMax main run function kah:gameloop/start_vote/nested_execute_13
execute if score vote7 main > voteMax main run function kah:gameloop/start_vote/nested_execute_14
scoreboard players operation map main = vote main
execute if score map main matches 0 store result score map main run random value 1..4
scoreboard players set stage main 2
tp @a 85 -26 -17 90 0
