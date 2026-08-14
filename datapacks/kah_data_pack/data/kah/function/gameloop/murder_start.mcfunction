item replace entity @s hotbar.0 from block 75 -13 6 container.26
execute if entity @s[scores={mrole=1}] run function kah:gameloop/murder_start/nested_execute_0
execute if entity @s[scores={mrole=2}] run function kah:gameloop/murder_start/nested_execute_1
execute if entity @s[scores={mrole=3}] run function kah:gameloop/murder_start/nested_execute_2
execute if entity @s[scores={mrole=4}] run function kah:gameloop/murder_start/nested_execute_3
execute if score map main matches 1 run tp @s 11.5 -44 16.0 90 0
execute if score map main matches 2 run tp @s -30 -36 190.0 90 0
