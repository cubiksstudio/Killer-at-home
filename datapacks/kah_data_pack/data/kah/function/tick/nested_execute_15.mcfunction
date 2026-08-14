execute store result score temp main run stopwatch query minecraft:game
scoreboard players operation time main = maxTime main
scoreboard players operation time main -= temp main
scoreboard players operation seconds main = time main
scoreboard players operation seconds main %= 60 main
scoreboard players operation seconds2 main = seconds main
scoreboard players operation seconds2 main %= 10 main
scoreboard players operation seconds main /= 10 main
scoreboard players operation minutes main = time main
scoreboard players operation minutes main /= 60 main
scoreboard players operation minutes2 main = minutes main
scoreboard players operation minutes2 main %= 10 main
scoreboard players operation minutes main /= 10 main
execute if score time main = overtime st run data modify storage temp timeColor set value {text: "", color: "red"}
execute if score time main <= overtime st unless score escape main matches 1 run function kah:tick/nested_execute_14
title @a actionbar [{storage: "temp", nbt: "timeColor", interpret: true, bold: true}, {score: {name: "minutes", objective: "main"}}, {score: {name: "minutes2", objective: "main"}}, ":", {score: {name: "seconds", objective: "main"}}, {score: {name: "seconds2", objective: "main"}}]
execute if stopwatch minecraft:game 30..31 as @a[team=murder] run function kah:gameloop/murder_start
execute unless entity @a[team=kids] run function kah:gameloop/end
execute unless entity @a[team=murder] run function kah:gameloop/end
execute if score time main matches ..0 run function kah:gameloop/end
