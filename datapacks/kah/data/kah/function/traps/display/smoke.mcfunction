particle minecraft:campfire_signal_smoke ~ ~ ~ 2.1 1.3 2.1 0.01 20 force @a[team=kids]
execute if score *smoke timer matches 0 run particle minecraft:campfire_cosy_smoke ~ ~ ~ 2.3 1.3 2.3 0 4 force @a[team=murder]
effect give @a[team=murder,distance=..5.2] invisibility 1 1 true