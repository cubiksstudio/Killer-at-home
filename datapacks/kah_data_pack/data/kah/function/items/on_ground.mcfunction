execute if entity @s[nbt={Item: {count: 1, components: {"minecraft:custom_data": {Trap: 2}}}}] run function kah:items/on_ground/nested_execute_0
execute if entity @s[nbt={Item: {count: 1, components: {"minecraft:custom_data": {Trap: 3}}}}] run function kah:items/on_ground/nested_execute_1
execute if entity @s[nbt={Item: {count: 1, components: {"minecraft:custom_data": {Trap: 4}}}}] run function kah:items/on_ground/nested_execute_2
execute if entity @s[nbt={Item: {count: 1, components: {"minecraft:custom_data": {Trap: 1}}}}] unless entity @e[tag=noCap, distance=..2] run function kah:items/make_trap with entity @s
execute if entity @s[nbt={Item: {count: 1, components: {"minecraft:custom_data": {Trap: 5}}}}] unless entity @e[tag=noCap, distance=..2] run function kah:items/make_trap with entity @s
execute if entity @s[nbt={Item: {components: {"minecraft:custom_data": {trash: 1}}}}] at @s run function kah:items/on_ground/nested_execute_4
function kah:items/make_display with entity @s
