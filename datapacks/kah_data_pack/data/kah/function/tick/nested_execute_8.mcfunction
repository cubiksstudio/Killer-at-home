scoreboard players remove @s timer 1
execute unless score @s round = round main run function kah:tick/nested_execute_1
execute if entity @s[team=kids, predicate=!kah:unluck] run function kah:items/traps/clear
execute unless score @s playerData = playerData main run function kah:util/player/reset
clear @s[team=lobby] minecraft:stick
execute if entity @s[team=murder] run function kah:tick/nested_execute_3
execute if entity @a[team=lobby] run function kah:tick/nested_execute_4
execute if score @s died matches 1.. run function kah:util/player/died
execute if entity @s[team=kids, scores={krole=4}, predicate=!kah:unluck] unless score @s hp = @s hp2 run function kah:tick/nested_execute_5
scoreboard players operation @s hp2 = @s hp
execute if entity @s[team=kids, scores={krole=2}] if stopwatch heal 20.. run effect give @s minecraft:regeneration 1 2 true
execute if entity @s[scores={block=1..}] run function kah:util/attack_block
execute at @s run fill ~-3 ~-3 ~-3 ~3 ~3 ~3 air replace light[level=5] strict
execute if entity @s[nbt={SelectedItem: {id: "minecraft:lantern"}}] at @s run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 light[level=5] replace air strict
execute if entity @a[scores={air=0..}] at @s if block ~ ~-2 ~ minecraft:furnace run scoreboard players remove @s air 2
execute if entity @a[x=-35, y=-45, z=188, dx=8, dy=6, dz=143] run scoreboard players remove @s air 2
execute if entity @a[scores={air=..599}] run scoreboard players add @s air 1
execute if entity @a[scores={air=0}] run function kah:tick/nested_execute_6
execute if entity @a[scores={air=200}] run function kah:tick/nested_execute_7
