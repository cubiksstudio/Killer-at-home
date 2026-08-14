scoreboard players add @s tp 1
effect give @s minecraft:unluck 1 1 true
effect give @s minecraft:slowness 1 1 true
execute as @s[nbt=!{SelectedItem: {id: "minecraft:carrot_on_a_stick"}}] run scoreboard players reset @s tp
execute at @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 1}}}}] run function kah:util/player/teleport/nested_execute_1
execute at @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 2}}}}] run function kah:util/player/teleport/nested_execute_3
execute at @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 3}}}}] run function kah:util/player/teleport/nested_execute_5
execute at @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 4}}}}] run function kah:util/player/teleport/nested_execute_7
execute if score @s tp matches 50.. run function kah:util/player/teleport/nested_execute_8
