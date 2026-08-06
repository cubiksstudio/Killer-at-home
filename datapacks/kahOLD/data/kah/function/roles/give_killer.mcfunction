team join murder @s
function kah:roles/util/give_item {slot:"hotbar.0",type:"minecraft:stone_axe",amount:1, \
name:{storage:"lang",nbt:"item7",interpret:true},data:'unbreakable={},use_cooldown={seconds:0.3}'}
effect give @a minecraft:instant_health 1 10

#1
execute if entity @s[scores={mrole=1}] run function kah:roles/util/give_balanced_item {def:6,plr:2,rand:1,slot:"hotbar.5",type:"minecraft:player_head",name:{storage:"lang",nbt:"trap1",interpret:true}, \
data:'profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1,team:2}'}


execute if entity @s[scores={mrole=1}] run function kah:roles/util/give_item {slot:"hotbar.2",type:"minecraft:splash_potion",amount:8, \
name:{storage:"lang",nbt:"potion1",interpret:true},data:'potion_contents={custom_color:6389753,custom_effects:[{id:nausea,duration:260,amplifier:1,show_particles:0b,show_icon:0b},{id:blindness,duration:200,amplifier:1,show_particles:0b,show_icon:0b},{id:slowness,duration:200,amplifier:1,show_particles:0b,show_icon:0b}]},max_stack_size=99,custom_name="",custom_data={team:2}'}
execute if entity @s[scores={mrole=1}] run function kah:roles/util/give_item {slot:"hotbar.3",type:"minecraft:potion",amount:5, \
name:{storage:"lang",nbt:"potion2",interpret:true},data:'potion_contents={custom_color:3847130,custom_effects:[{id:invisibility,duration:650,amplifier:1,show_particles:0b}]},consumable={consume_seconds:0.5},max_stack_size=99,custom_data={team:2}'}
execute if entity @s[scores={mrole=1}] run function kah:roles/util/give_item {slot:"hotbar.4",type:"minecraft:potion",amount:5, \
name:{storage:"lang",nbt:"potion3",interpret:true},data:'potion_contents={custom_color:16701501,custom_effects:[{id:speed,duration:370,amplifier:2,show_particles:0b}]},consumable={consume_seconds:0.5},max_stack_size=99,custom_data={team:2}'}


#2
execute if entity @s[scores={mrole=2}] run function kah:roles/util/give_item {slot:"hotbar.2",type:"minecraft:firework_star",amount:4, \
name:{storage:"lang",nbt:"smoke1",interpret:true},data:'custom_data={Trap:2,team:2},max_stack_size=99'}
execute if entity @s[scores={mrole=2}] run function kah:roles/util/give_item {slot:"hotbar.3",type:"minecraft:bone_meal",amount:8, \
name:{storage:"lang",nbt:"smoke2",interpret:true},data:'custom_data={Trap:3,team:2},max_stack_size=99'}

execute if entity @s[scores={mrole=2}] run function kah:roles/util/give_balanced_item {def:8,plr:2,rand:1,slot:"hotbar.4",type:"minecraft:prismarine_crystals", \
name:{storage:"lang",nbt:"trap2",interpret:true},data:'custom_data={Trap:4,team:2},max_stack_size=99'}


#3
execute if entity @s[scores={mrole=3}] run function kah:roles/util/give_balanced_item {def:10,plr:2,rand:5,slot:"hotbar.2",type:"minecraft:player_head",name:{storage:"lang",nbt:"trap1",interpret:true}, \
data:'profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1,team:2}'}
execute if entity @s[scores={mrole=3}] run function kah:roles/util/give_balanced_item {def:5,plr:3,rand:10,slot:"hotbar.3",type:"minecraft:player_head",name:{storage:"lang",nbt:"trap3",interpret:true}, \
data:'profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI2ZGUzZTY4Yzk3MTZiNGZjZTU4NjMwZGFhMTM4MmZhYTUwYWE4MzdkMDc2NGIzZGU3MGFlZjQ1YzM2MTk5NSJ9fX0="}]},minecraft:custom_data={Trap:5,team:2}'}
execute if entity @s[scores={mrole=3}] run function kah:roles/util/give_balanced_item {def:15,plr:0,rand:18,slot:"hotbar.4",type:"minecraft:prismarine_crystals", \
name:{storage:"lang",nbt:"trap2",interpret:true},data:'custom_data={Trap:4,team:2},max_stack_size=99'}
execute if entity @s[scores={mrole=3}] run function kah:roles/util/give_balanced_item {def:3,plr:3,rand:8,slot:"hotbar.5",type:"minecraft:amethyst_shard", \
name:{storage:"lang",nbt:"shot",interpret:true},data:'custom_data={fire:1,team:2},max_stack_size=99'}

execute if entity @s[scores={mrole=3}] run function kah:roles/util/give_item {slot:"hotbar.8",type:"minecraft:bubble_coral",amount:1, \
name:{storage:"lang",nbt:"tp4",interpret:true},data:'consumable={animation:bow,consume_seconds:1.4,has_consume_particles:false,sound:"minecraft:ambient.soul_sand_valley.mood"},use_remainder={id:"minecraft:bubble_coral",components:{custom_data:{tp:4,tpj:1,team:2}}},custom_data={tp:4,team:2}'}

#4
execute if entity @s[scores={mrole=4}] run function kah:roles/util/give_balanced_item {def:4,plr:1,rand:1,slot:"hotbar.2",type:"minecraft:ender_pearl", \
name:{storage:"lang",nbt:"item8",interpret:true},data:'custom_data={team:2}'}
execute if entity @s[scores={mrole=4}] run function kah:roles/util/give_balanced_item {def:3,plr:3,rand:1s,slot:"hotbar.1",type:"minecraft:amethyst_shard", \
name:{storage:"lang",nbt:"shot",interpret:true},data:'custom_data={fire:1,team:2},max_stack_size=99'}

execute if entity @s[scores={mrole=4}] run function kah:roles/util/give_item {slot:"hotbar.6",type:"minecraft:tube_coral",amount:1, \
name:{storage:"lang",nbt:"tp1",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.crimson_forest.mood"},use_remainder={id:"minecraft:tube_coral",components:{custom_data:{tp:1,tpj:1,team:2}}},custom_data={tp:1,team:2}'}
execute if entity @s[scores={mrole=4}] run function kah:roles/util/give_item {slot:"hotbar.7",type:"minecraft:fire_coral",amount:1, \
name:{storage:"lang",nbt:"tp2",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.warped_forest.mood"},use_remainder={id:"minecraft:fire_coral",components:{custom_data:{tp:2,tpj:1,team:2}}},custom_data={tp:2,team:2}'}
execute if entity @s[scores={mrole=4}] run function kah:roles/util/give_item {slot:"hotbar.8",type:"minecraft:horn_coral_fan",amount:1, \
name:{storage:"lang",nbt:"tp3",interpret:true},data:'consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.nether_wastes.mood"},use_remainder={id:"minecraft:horn_coral_fan",components:{custom_data:{tp:3,tpj:1,team:2}}},custom_data={tp:3,team:2}'}