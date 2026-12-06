execute if score stage main matches 0..2 run team join lobby @a
execute as @a run function kah:tick/nested_execute_13
effect give @a minecraft:saturation 10 1 true
execute unless score debug main matches 1.. run function kah:tick/nested_execute_14
execute if score stage main matches 1..2 run function kah:tick/nested_execute_15
execute if score stage main matches 3 run function kah:tick/nested_execute_18
execute if score stage main matches 5 run function kah:tick/nested_execute_20
execute as @e[type=item] run function kah:tick/nested_execute_21
execute as @e[type=minecraft:marker, tag=trap] at @s run function kah:tick/nested_execute_22
execute as @e[type=minecraft:item_display, tag=trap] at @s run function kah:tick/nested_execute_23
scoreboard players enable @a settings
execute as @a[scores={settings=1..}] run function kah:settings/trigger
kill @e[type=minecraft:item, nbt={Item: {id: "minecraft:stick"}}]
execute if stopwatch minecraft:smoke 1.. run stopwatch restart smoke
execute if stopwatch minecraft:heal 20.. run stopwatch restart heal
execute at @e[type=bat] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.9f, 0.9f, 0.9f], translation: [-0.375f, -0.375f, -0.375f]}}
execute at @e[type=bat] run setblock ~ ~ ~ minecraft:acacia_leaves[persistent=true]
kill @e[type=bat]
