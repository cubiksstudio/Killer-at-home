scoreboard players set stage main 3
scoreboard players add round main 1
scoreboard players operation @a round = round main

#role set
as @a[scores={furmur=1..}] run team join murder @s
unless entity @a[scores={furmur=1..}]:
    team join murder @r
    if score gamemode main matches 3 run team join murder @r
team join kids @a[team=!murder]

scoreboard players set infect main 0
if score gamemode main matches 1..2 run scoreboard players set infect main 1

#tp
tp @a[team=murder] 74.0 -26 -78 180 0
tp @a[team=kids] 74.0 -26 -48 180 0


function kah:gameloop/clear
execute store result storage minecraft:temp map int 1 run scoreboard players get map main
function kah:maps/set with storage minecraft:temp
unless score gamemode main matches 1:
    function kah:maps/keyspawn with storage temp