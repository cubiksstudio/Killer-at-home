attribute @s minecraft:movement_speed base set .122
attribute @s minecraft:sneaking_speed base set .112
execute if entity @s[scores={role=1}] run attribute @s minecraft:max_health base set 60
execute if entity @s[scores={role=2}] run attribute @s minecraft:max_health base set 24
execute if entity @s[scores={role=3}] run attribute @s minecraft:max_health base set 3
execute if entity @s[scores={role=3}] run attribute @s minecraft:movement_speed base set .143
execute if entity @s[scores={role=3}] run attribute @s minecraft:scale base set 0.5
effect give @a instant_health 1 10 true


execute if entity @s[scores={role=2}] run function kah:roles/util/give_item {slot:"weapon.offhand",type:"wooden_sword",amount:1, \
name:{storage:"lang",nbt:"item6",interpret:true},data:'max_damage=60,blocks_attacks={block_sound:"minecraft:item.shield.block",disable_cooldown_scale:2.7, \
damage_reductions:[{horizontal_blocking_angle:80,base:69,factor:100}],item_damage:{base:10,factor:0,threshold:2}},custom_data={team:1}',name:{storage:"lang",nbt:"item6",interpret:true}}


execute if entity @s[scores={role=5}] run function kah:roles/util/give_item {slot:"weapon.offhand",type:"nautilus_shell",amount:1, \
name:{storage:"lang",nbt:"item1",interpret:true},data:'death_protection={death_effects:[{type:apply_effects,effects:[{amplifier:5,duration:120,id:"minecraft:speed"}]}]},custom_name={storage:"lang",nbt:"item1",interpret:true},custom_data={team:1}'}



execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.0"}
execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.1"}
execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.2"}
execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.3"}
execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.4"}
execute if entity @s[scores={role=6}] run function kah:roles/util/role6 {slot:"hotbar.5"}