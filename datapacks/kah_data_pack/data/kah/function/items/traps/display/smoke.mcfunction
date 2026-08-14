particle minecraft:campfire_signal_smoke ~ ~ ~ 2.1 1.3 2.1 0.01 10 force @a[team=kids]
execute if stopwatch smoke 1.. run particle minecraft:campfire_cosy_smoke ~ ~ ~ 2.3 1.3 2.3 0 2 force @a[team=!kids]
effect give @a[team=murder, distance=..5.2] invisibility 1 1 true
