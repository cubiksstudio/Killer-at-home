execute as @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 1}}}}] run data modify storage minecraft:temp c set value "B"
execute as @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 2}}}}] run data modify storage minecraft:temp c set value "R"
execute as @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 3}}}}] run data modify storage minecraft:temp c set value "Y"
execute as @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tp: 4}}}}] run function kah:util/player/random_tp
function kah:util/player/tp with storage minecraft:temp
scoreboard players reset @s tp
