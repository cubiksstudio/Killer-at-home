scoreboard players set vote0 main 0
execute as @a[scores={vote=0}] run scoreboard players add vote0 main 1
execute as @e[type=text_display, tag=vote0] run data modify entity @s text set value {score: {name: "vote0", objective: "main"}}
scoreboard players set vote1 main 0
execute as @a[scores={vote=1}] run scoreboard players add vote1 main 1
execute as @e[type=text_display, tag=vote1] run data modify entity @s text set value {score: {name: "vote1", objective: "main"}}
scoreboard players set vote2 main 0
execute as @a[scores={vote=2}] run scoreboard players add vote2 main 1
execute as @e[type=text_display, tag=vote2] run data modify entity @s text set value {score: {name: "vote2", objective: "main"}}
scoreboard players set vote3 main 0
execute as @a[scores={vote=3}] run scoreboard players add vote3 main 1
execute as @e[type=text_display, tag=vote3] run data modify entity @s text set value {score: {name: "vote3", objective: "main"}}
scoreboard players set vote4 main 0
execute as @a[scores={vote=4}] run scoreboard players add vote4 main 1
execute as @e[type=text_display, tag=vote4] run data modify entity @s text set value {score: {name: "vote4", objective: "main"}}
scoreboard players set vote5 main 0
execute as @a[scores={vote=5}] run scoreboard players add vote5 main 1
execute as @e[type=text_display, tag=vote5] run data modify entity @s text set value {score: {name: "vote5", objective: "main"}}
scoreboard players set vote6 main 0
execute as @a[scores={vote=6}] run scoreboard players add vote6 main 1
execute as @e[type=text_display, tag=vote6] run data modify entity @s text set value {score: {name: "vote6", objective: "main"}}
scoreboard players set vote7 main 0
execute as @a[scores={vote=7}] run scoreboard players add vote7 main 1
execute as @e[type=text_display, tag=vote7] run data modify entity @s text set value {score: {name: "vote7", objective: "main"}}
execute store result score temp main run stopwatch query minecraft:vote
scoreboard players operation time main = voteTime st
scoreboard players operation time main -= temp main
title @a actionbar {score: {name: "time", objective: "main"}, bold: true}
execute if score temp main = voteTime st run function kah:gameloop/start_vote
