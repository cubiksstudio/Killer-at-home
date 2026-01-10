execute if entity @s[scores={role=1}] run attribute @s minecraft:max_health base set 60
execute if entity @s[scores={role=2}] run attribute @s minecraft:max_health base set 24
execute if entity @s[scores={role=3}] run attribute @s minecraft:max_health base set 3
execute if entity @s[scores={role=3}] run attribute @s minecraft:movement_speed base set .143
execute if entity @s[scores={role=3}] run attribute @s minecraft:scale base set 0.5


execute if entity @s[scores={role=2}] run function kah:roles/util/give_item {slot:"weapon.offhand",type:"wooden_sword",amount:1, \
name:{storage:"lang",nbt:"item6",interpret:true},data:'max_damage=60,blocks_attacks={block_sound:"minecraft:item.shield.block",disable_cooldown_scale:2.7, \
damage_reductions:[{horizontal_blocking_angle:80,base:69,factor:100}],item_damage:{base:10,factor:0,threshold:2}}'}


execute if entity @s[scores={role=5}] run function kah:roles/util/give_item {slot:"weapon.offhand",type:"nautilus_shell",amount:1, \
name:{storage:"lang",nbt:"item1",interpret:true},data:'death_protection={death_effects:[{type:apply_effects,effects:[{amplifier:5,duration:120,id:"minecraft:speed"}]}]},custom_name={storage:"lang",nbt:"item1",interpret:true}'}


execute if score *var map matches 1 if entity @s[scores={role=6}] run function kah:roles/util/give_item {slot:"hotbar.0",type:"sweet_berries",amount:2, \
name:{storage:"lang",nbt:"item1",interpret:true},data:'max_stack_size=1,custom_name={storage:"lang",nbt:"trap2",interpret:true},food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:1,id:"minecraft:instant_health",show_icon:true,show_particles:false}]}],consume_seconds:0.3}'}

execute if score *var map matches 1 if entity @s[scores={role=6}] run give @s minecraft:glow_berries\
[] 2
function kah:roles/util/give_item {slot:"hotbar.1",type:"glow_berries",amount:2, \
name:{storage:"lang",nbt:"item1",interpret:true},data:'max_stack_size=1,custom_name={storage:"lang",nbt:"trap3",interpret:true},food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:2,duration:200,id:"minecraft:speed",show_icon:true,show_particles:false}]}],consume_seconds:0.5}'}

execute if score *var map matches 1 if entity @s[scores={role=6}] run give @s minecraft:clay_ball\
[custom_data={trash:1},custom_name={storage:"lang",nbt:"trap4",interpret:true},max_stack_size=1]



execute if score *var map matches 2 if entity @s[scores={role=6}] run give @s minecraft:sweet_berries\
[max_stack_size=1,custom_name={storage:"lang",nbt:"trap2",interpret:true},food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:1,id:"minecraft:instant_health",show_icon:true,show_particles:false}]}],consume_seconds:0.3}] 2

execute if score *var map matches 2 if entity @s[scores={role=6}] run give @s minecraft:cookie\
[max_stack_size=1,custom_name={storage:"lang",nbt:"trap5",interpret:true},food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:140,id:"minecraft:invisibility",show_icon:true,show_particles:false}]}],consume_seconds:1.2}] 2

execute if score *var map matches 2 if entity @s[scores={role=6}] run give @s minecraft:clay_ball\
[custom_data={trash:1},custom_name={storage:"lang",nbt:"trap4",interpret:true},max_stack_size=1]
