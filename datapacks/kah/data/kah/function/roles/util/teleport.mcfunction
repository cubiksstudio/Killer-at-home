data modify storage minecraft:temp c set value ""
execute store result storage minecraft:temp m int 1 run scoreboard players get *var map
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] run data modify storage minecraft:temp c set value "B"
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] run data modify storage minecraft:temp c set value "R"
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] run data modify storage minecraft:temp c set value "Y"
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:4}}}}] run function kah:roles/util/random_tp

function kah:roles/util/tp with storage minecraft:temp


execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] run function kah:roles/util/give_item {slot:"weapon.mainhand",type:"minecraft:tube_coral",amount:1, \
name:{storage:"lang",nbt:"tp1",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.crimson_forest.mood"},use_remainder={id:"minecraft:tube_coral",components:{custom_data:{tp:1,tpj:1}}},custom_data={tp:1}'}
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] run function kah:roles/util/give_item {slot:"weapon.mainhand",type:"minecraft:fire_coral",amount:1, \
name:{storage:"lang",nbt:"tp2",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.warped_forest.mood"},use_remainder={id:"minecraft:fire_coral",components:{custom_data:{tp:2,tpj:1}}},custom_data={tp:2}'}
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] run function kah:roles/util/give_item {slot:"weapon.mainhand",type:"minecraft:horn_coral_fan",amount:1, \
name:{storage:"lang",nbt:"tp3",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.nether_wastes.mood"},use_remainder={id:"minecraft:horn_coral_fan",components:{custom_data:{tp:3,tpj:1}}},custom_data={tp:3}'}
execute as @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:4}}}}] run function kah:roles/util/give_item {slot:"weapon.mainhand",type:"minecraft:bubble_coral",amount:1, \
name:{storage:"lang",nbt:"tp4",interpret:true},data:'consumable={animation:bow,consume_seconds:1.4,has_consume_particles:false,sound:"minecraft:ambient.soul_sand_valley.mood"},use_remainder={id:"minecraft:bubble_coral",components:{custom_data:{tp:4,tpj:1}}},custom_data={tp:4}'}
