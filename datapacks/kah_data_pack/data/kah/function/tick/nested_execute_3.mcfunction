effect give @s minecraft:instant_health 1 10
execute if entity @s[predicate=!kah:unluck] run function kah:tick/nested_execute_2
execute if entity @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tpj: 1}}}}] run function kah:util/player/teleport
execute if entity @s[nbt={SelectedItem: {components: {"minecraft:custom_data": {tpj: 2}}}}] run function kah:util/player/teleport_reset
item replace entity @s[scores={mrole=1}] armor.head with minecraft:stick[item_model="minecraft:acacia_button", custom_model_data={floats: [1]}, item_name=[{text: "\u041c\u0430\u0441\u043a\u0430 ", color: "dark_red"}, {text: "\u043c\u0435\u0434\u0432\u0435\u0434\u044f", color: "#6b3c10", bold: true}]]
item replace entity @s[scores={mrole=2}] armor.head with minecraft:stick[item_model="minecraft:acacia_button", custom_model_data={floats: [2]}, item_name=[{text: "\u041c\u0430\u0441\u043a\u0430 ", color: "dark_red"}, {text: "\u043b\u0438\u0441\u044b", color: "#d36f12", bold: true}]]
item replace entity @s[scores={mrole=3}] armor.head with minecraft:stick[item_model="minecraft:acacia_button", custom_model_data={floats: [3]}, item_name=[{text: "\u041c\u0430\u0441\u043a\u0430 ", color: "dark_red"}, {text: "\u0436\u0430\u0431\u044b", color: "#2b5f0c", bold: true}]]
item replace entity @s[scores={mrole=4}] armor.head with minecraft:stick[item_model="minecraft:acacia_button", custom_model_data={floats: [4]}, item_name=[{text: "\u041c\u0430\u0441\u043a\u0430 ", color: "dark_red"}, {text: "\u0437\u0430\u0439\u0446\u0430", color: "#b9ccd4", bold: true}]]
execute if entity @s[nbt={active_effects: [{id: "minecraft:invisibility"}]}] run item replace entity @s armor.head with air
execute if score @s tp matches 1.. run function kah:util/player/teleport
