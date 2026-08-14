execute at @e[tag=barrier] run particle minecraft:dust{color: [0.24d, 0.78d, 0.91d], scale: 0.6d} ~ ~2 ~ 2 0.9 0.1 1 4 force
scoreboard players set maxPlayers main 0
scoreboard players set players main 0
execute as @a[team=!lobby] run function kah:tick/nested_execute_11
execute as @a[team=!lobby] run function kah:gameloop/role_select
execute unless score players main = maxPlayers main run stopwatch restart minecraft:vote
execute if stopwatch vote 6.. run function kah:tick/nested_execute_12
