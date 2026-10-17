scoreboard players set stage main 5
scoreboard players set escape main 0
scoreboard players operation maxTime main = maxGame st

tp @a[team=murder] 106 -20 -41
if score map main matches 1 run tp @a[team=kids] -13 -38 42
if score map main matches 2 run tp @a[team=kids] -45 -24 198

as @a[team=kids]:
    if entity @s[scores={krole=2}]:
        item replace entity @s hotbar.0 from block 75 -13 6 container.25
    if entity @s[scores={krole=5}]:
        item replace entity @s hotbar.0 from block 75 -13 6 container.20
    if entity @s[scores={krole=6}]:
        function kah:util/give_random_item {slot:"hotbar.0"}
        function kah:util/give_random_item {slot:"hotbar.1"}
        function kah:util/give_random_item {slot:"hotbar.2"}
        function kah:util/give_random_item {slot:"hotbar.3"}
        function kah:util/give_random_item {slot:"hotbar.4"}
        function kah:util/give_random_item {slot:"hotbar.5"}

stopwatch restart minecraft:game
data modify storage temp timeColor set value {text:"",color:"white"}

execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[tag=elevator] run function kah:util/elevator/up
kill @e[tag=elevator]
summon minecraft:block_display -25.5 -22.5 194.5 {Passengers: [{block_state: {Name: "minecraft:spruce_slab", Properties: {type: "top", waterlogged: "false"}}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [-0.5f, -1.5f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_slab", Properties: {type: "bottom", waterlogged: "false"}}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: [-0.5f, 0.5f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_planks"}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, -0.7071068f, 0.0f, 0.7071068f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.009999996f, 1.0000005f, 0.99999994f], translation: [0.5f, -0.49999997f, -0.5f]}}, {block_state: {Name: "minecraft:spruce_planks"}, id: "minecraft:block_display", transformation: {left_rotation: [0.0f, 1.0f, 0.0f, 0.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.01f, 1.0f, 1.0f], translation: [0.5f, -0.49999997f, 0.5f]}}, {Passengers: [{id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite_stairs"}, transformation: {left_rotation: [0.0f, 0.0f, 0.36650127f, 0.93041754f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.20000005f, 0.20000005f, 0.10000002f], translation: [0.1875f, -0.125f, -0.5f]}}], id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite"}, transformation: {left_rotation: [0.0f, 0.0f, 1.0f, 0.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.32f, 0.32f, 0.05f], translation: [0.1875f, -0.125f, -0.5f]}}, {Passengers: [{id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite_stairs"}, transformation: {left_rotation: [0.0f, 0.0f, 0.93041754f, -0.36650124f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.20000006f, 0.20000006f, 0.10000002f], translation: [0.1875f, 0.25f, -0.5f]}}], id: "minecraft:item_display", item: {count: 1, id: "minecraft:polished_andesite"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.32f, 0.32f, 0.05f], translation: [0.1875f, 0.25f, -0.5f]}}], block_state: {Name: "minecraft:spruce_planks"}, transformation: {left_rotation: [0.0f, 0.7071068f, 0.0f, 0.7071068f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.009999998f, 1.0000005f, 0.99999994f], translation: [-0.5f, -0.49999997f, 0.5f]},Tags:["elevator"]}