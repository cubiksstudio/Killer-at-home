effect give @s minecraft:instant_health 1 10
execute unless score @s timer matches 0.. run effect clear @s minecraft:slowness
execute unless score @s timer matches 0.. run effect clear @s minecraft:nausea
execute unless score @s timer matches 0.. run effect clear @s minecraft:blindness
execute unless score @s timer matches 0.. run attribute @s minecraft:attack_knockback base set 1
scoreboard players remove @s timer 1
attribute @s minecraft:attack_damage base reset
execute if entity @s[scores={mrole=2}] run attribute @s minecraft:movement_speed base set .138
execute if entity @s[scores={mrole=4}] run attribute @s minecraft:movement_speed base set .131
attribute @s minecraft:max_health base set 20


item replace entity @s[scores={mrole=1}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[1]},item_name=[{text:"Маска ",color:dark_red},{text:"медведя",color:"#6b3c10",bold:true}]]
item replace entity @s[scores={mrole=2}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[2]},item_name=[{text:"Маска ",color:dark_red},{text:"лисы",color:"#d36f12",bold:true}]]
item replace entity @s[scores={mrole=3}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[3]},item_name=[{text:"Маска ",color:dark_red},{text:"жабы",color:"#2b5f0c",bold:true}]]
item replace entity @s[scores={mrole=4}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[4]},item_name=[{text:"Маска ",color:dark_red},{text:"зайца",color:"#b9ccd4",bold:true}]]

execute as @a[nbt={active_effects:[{id:"minecraft:invisibility"}]}] run item replace entity @s armor.head with air