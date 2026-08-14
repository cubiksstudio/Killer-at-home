$summon minecraft:item_display ~ ~ ~ {Tags:["itemDisplay"],Rotation: $(Rotation), item: $(Item), item_display: "fixed", transformation: {left_rotation: [-0.7071068f, 0.0f, 0.0f, 0.7071068f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.48f, 0.48f, 0.48f], translation: [0.0f, 0.025f, 0.0f]}}
summon interaction ~ ~ ~ {Tags: ["itemInteraction"], height: 0.125d, width: 0.49d}
execute if entity @s[nbt={Item: {components: {"minecraft:custom_data": {team: 1}}}}] run team join kids @n[type=minecraft:interaction, tag=itemInteraction]
execute if entity @s[nbt={Item: {components: {"minecraft:custom_data": {team: 2}}}}] run team join murder @n[type=minecraft:interaction, tag=itemInteraction]
kill @s
