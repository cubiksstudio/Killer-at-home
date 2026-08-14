effect give @a minecraft:invisibility infinite 1 true
execute as @e[type=minecraft:text_display, tag=mapVote] run data modify entity @s[type=minecraft:text_display] see_through set value true
forceload remove all
scoreboard players set stage main 1
tp @a 67 -26 -17 90 0
