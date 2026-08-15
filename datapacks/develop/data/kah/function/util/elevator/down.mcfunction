execute at @s unless score elev main matches 0:
    execute as @e[distance=..1.3] at @s run tp @s ~ ~-6 ~
    at @s:
        setblock ~-1 ~6 ~ minecraft:polished_tuff_wall destroy
        setblock ~-1 ~ ~ air
        playsound minecraft:block.wooden_trapdoor.close ambient @a ~ ~ ~ 1 1
    scoreboard players remove elev main 1