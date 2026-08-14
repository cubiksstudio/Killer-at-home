$summon minecraft:item_display ~ ~ ~ {Tags:["itemDisplay","trapB","trap"],Rotation: $(Rotation), item: $(Item), item_display: "ground", transformation: {left_rotation: [0.0f, 0.037424028f, 0.0f, 0.9992996f], right_rotation: [0.0f, 0.037282243f, 0.0f, -0.99930483f], scale: [1.8125023f, 1.8125023f, 1.8125023f], translation: [0.0f, -0.15f, 0.0f]}}
summon interaction ~ ~ ~ {Tags: ["itemInteraction"], height: 0.125d, width: 0.4375d}
team join murder @n[type=minecraft:interaction, tag=itemInteraction]
execute if entity @s[nbt={Item: {components: {"minecraft:custom_data": {Trap: 1}}}}] run tag @n[type=minecraft:item_display, tag=itemDisplay] add trap1
execute if entity @s[nbt={Item: {components: {"minecraft:custom_data": {Trap: 5}}}}] run tag @n[type=minecraft:item_display, tag=itemDisplay] add trap5
playsound minecraft:block.anvil.break
kill @s
data remove entity @s Item
