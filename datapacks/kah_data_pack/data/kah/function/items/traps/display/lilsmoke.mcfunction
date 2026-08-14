execute if stopwatch smoke 1.. run particle minecraft:dust{color: [0.87d, 0.87d, 0.87d], scale: 0.7d} ~ ~ ~ 0.6 0.8 0.6 0 2 force @a[team=kids]
particle minecraft:dust{color: [0.87d, 0.87d, 0.87d], scale: 0.6d} ~ ~ ~ 0.6 0.8 0.6 0 1 force @a[team=!kids]
effect give @a[team=murder, scores={mrole=2}, distance=..2.2] invisibility 1 1 true
