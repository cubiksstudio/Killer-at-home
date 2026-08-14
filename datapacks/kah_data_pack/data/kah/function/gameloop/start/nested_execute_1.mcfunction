execute if entity @s[scores={krole=2}] run item replace entity @s hotbar.0 from block 75 -13 6 container.25
execute if entity @s[scores={krole=5}] run item replace entity @s hotbar.0 from block 75 -13 6 container.20
execute if entity @s[scores={krole=6}] run function kah:gameloop/start/nested_execute_0
