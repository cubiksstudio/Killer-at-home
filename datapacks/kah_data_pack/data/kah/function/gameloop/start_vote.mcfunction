stopwatch restart vote
scoreboard players set @a vote -1
execute if score stage main matches 2 run function kah:gameloop/start_vote/nested_execute_7
execute if score stage main matches 1 run function kah:gameloop/start_vote/nested_execute_15
execute if score stage main matches 0 run function kah:gameloop/start_vote/nested_execute_16
