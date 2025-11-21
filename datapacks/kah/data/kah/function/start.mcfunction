execute if score *game timer matches 0.. run return fail
execute unless entity @a[team=murder] unless entity @a[scores={furmur=1}] run team join murder @r
execute unless entity @a[team=murder] as @a[scores={furmur=1}] run team join murder @s
team join kids @a[team=!murder]
execute as @a[team=kids] run attribute @s minecraft:scale base set 0.65
scoreboard players set *var start 600
execute if score *var map matches 1 run tp @a[team=kids] -14 -38 41
execute if score *var map matches 2 run tp @a[team=kids] -44.5 -24 198.5
clear @a
scoreboard players set @a furmur 0
scoreboard players set *var win 1
scoreboard players set @a air 600
scoreboard players set *game timer 12000
scoreboard players set *var help 0
execute if score *var lang matches 1 run title @a[team=murder] title "Игра началась!"
execute if score *var lang matches 2 run title @a[team=murder] title "Game start!"

execute store result storage temp map int 1 run scoreboard players get *var map
function kah:doors/set with storage temp
function kah:doors/keyspawn with storage temp


#роли
execute as @a[team=kids] run function kah:roles/give_kids

execute as @a[team=murder] run function kah:roles/give_killer


#лифт
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
kill @e[tag=elevator]
summon minecraft:block_display -25.5 -22.5 194.5 {Passengers: [{block_state: {Name: "minecraft:spruce_slab", Properties: {type: "top", waterlogged: "false"}}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [-0.5f, -1.5f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_slab", Properties: {type: "bottom", waterlogged: "false"}}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [-0.5f, 0.5f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_planks"}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, -0.7071068f, 0.0f, 0.7071068f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.009999996f, 1.0000005f, 0.99999994f], translation: [0.5f, -0.49999997f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_planks"}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.01f, 1.0f, 1.0f], translation: [0.5f, -0.49999997f, 0.5f]}}, {Passengers: [{id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite_stairs"}, transformation: {left_rotation: [0.0f, 0.0f, 0.36650127f, 0.93041754f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.20000005f, 0.20000005f, 0.10000002f], translation: [0.1875f, -0.125f, -0.5f]}}], id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite"}, transformation: {left_rotation: [0.0f, 0.0f, 1.0f, 0.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.32f, 0.32f, 0.05f], translation: [0.1875f, -0.125f, -0.5f]}}, {Passengers: [{id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite_stairs"}, transformation: {left_rotation: [0.0f, 0.0f, 0.93041754f, -0.36650124f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.20000006f, 0.20000006f, 0.10000002f], translation: [0.1875f, 0.25f, -0.5f]}}], id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.32f, 0.32f, 0.05f], translation: [0.1875f, 0.25f, -0.5f]}}], block_state: {Name: "minecraft:spruce_planks"}, transformation: {left_rotation: [0.0f, 0.7071068f, 0.0f, 0.7071068f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.009999998f, 1.0000005f, 0.99999994f], translation: [-0.5f, -0.49999997f, 0.5f]},Tags:["elevator"]}