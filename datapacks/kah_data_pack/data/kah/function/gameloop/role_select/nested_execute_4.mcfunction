execute store result score temp main run stopwatch query minecraft:vote
scoreboard players set time main 6
scoreboard players operation time main -= temp main
data modify storage temp ready set value {score: {name: "time", objective: "main"}, color: "#3eafcf"}
