execute store result score *rand start run random value 1..100



#хилл
$execute if score *rand start matches 1..24 run function kah:roles/util/give_item {slot:"$(slot)",type:"sweet_berries",amount:1, \
name:{storage:"lang",nbt:"item2",interpret:true},data:'max_stack_size=1,food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:1,id:"minecraft:instant_health",show_icon:true,show_particles:false}]}],consume_seconds:0.3},custom_data={team:1}'}

#скорость
$execute if score *rand start matches 25..48 run function kah:roles/util/give_item {slot:"$(slot)",type:"glow_berries",amount:1, \
name:{storage:"lang",nbt:"item3",interpret:true},data:'max_stack_size=1,food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:2,duration:200,id:"minecraft:speed",show_icon:true,show_particles:false}]}],consume_seconds:0.5},custom_data={team:1}'}

#камень
$execute if score *rand start matches 49..72 run function kah:roles/util/give_item {slot:"$(slot)",type:"clay_ball",amount:1, \
name:{storage:"lang",nbt:"item4",interpret:true},data:'custom_data={trash:1,team:1}'}

#печенька
$execute if score *rand start matches 73..96 run function kah:roles/util/give_item {slot:"$(slot)",type:"cookie",amount:1, \
name:{storage:"lang",nbt:"item5",interpret:true},data:'max_stack_size=1,food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:140,id:"minecraft:invisibility",show_icon:true,show_particles:false}]}],consume_seconds:1.2},custom_data={team:1}'}

#мегахил
$execute if score *rand start matches 97 run function kah:roles/util/give_item {slot:"$(slot)",type:"sweet_berries",amount:5, \
name:{storage:"lang",nbt:"item2",interpret:true},data:'max_stack_size=1,food={nutrition:0,saturation:0,can_always_eat:true},\
consumable={on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:1,id:"minecraft:instant_health",show_icon:true,show_particles:false}]}],consume_seconds:0.3},custom_data={team:1}'}

#мегакамни
$execute if score *rand start matches 98 run function kah:roles/util/give_item {slot:"$(slot)",type:"clay_ball",amount:5, \
name:{storage:"lang",nbt:"item4",interpret:true},data:'custom_data={trash:1,team:1}'}

#меч
$execute if score *rand start matches 99 run function kah:roles/util/give_item {slot:"$(slot)",type:"wooden_sword",amount:1, \
name:{storage:"lang",nbt:"item6",interpret:true},data:'max_damage=60,blocks_attacks={block_sound:"minecraft:item.shield.block",disable_cooldown_scale:2.7, \
damage_reductions:[{horizontal_blocking_angle:80,base:69,factor:100}],item_damage:{base:10,factor:0,threshold:2}},custom_data={team:1}'}

#ракушка
$execute if score *rand start matches 100 run function kah:roles/util/give_item {slot:"$(slot)",type:"nautilus_shell",amount:1, \
name:{storage:"lang",nbt:"item1",interpret:true},data:'death_protection={death_effects:[{type:apply_effects,effects:[{amplifier:5,duration:120,id:"minecraft:speed"}]}]},custom_data={team:1}'}