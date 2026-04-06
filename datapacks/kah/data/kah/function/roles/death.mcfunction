team join died
#execute if score *game timer matches ..-1 run team join lobby
execute if entity @s[team=lobby] run return 1

execute if score *var infect matches 1 run function kah:roles/util/infect

execute if score *var map matches 1 if score *var infect matches 0 run tp @s -21.0 -13.0 16.0 180 0
execute if score *var map matches 2 if score *var infect matches 0 run tp @s -29.0 -13 225.0 180 0

scoreboard players set @s died 0