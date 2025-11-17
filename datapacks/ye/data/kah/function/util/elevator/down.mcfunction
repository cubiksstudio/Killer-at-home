execute at @s unless score *var elev matches 0 run execute as @e[distance=..1.3] at @s run tp @s ~ ~-6 ~
execute at @s unless score *var elev matches 0 run setblock ~-1 ~6 ~ minecraft:polished_tuff_wall destroy
execute at @s unless score *var elev matches 0 run setblock ~-1 ~ ~ air
execute at @s unless score *var elev matches 0 run playsound minecraft:block.wooden_trapdoor.close ambient @a ~ ~ ~ 1 1
execute at @s unless score *var elev matches 0 run scoreboard players remove *var elev 1
execute at @s as @e[tag=elDown] run data remove entity @s interaction