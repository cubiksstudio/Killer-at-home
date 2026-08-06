scoreboard players set stage main 3
execute as @a[scores={furmur=1..}] run team join murder @s
execute unless entity @a[scores={furmur=1..}] run function kah:gameloop/role_select/nested_execute_0
