kill @e[type=minecraft:item_frame]
kill @e[type=minecraft:item]
kill @e[tag=Trap]
clear @a
execute if score *var lang matches 1 run clone -16 -55 27 -16 -55 27 -16 -60 27
execute if score *var lang matches 2 run clone -16 -54 27 -16 -54 27 -16 -60 27
summon minecraft:armor_stand -15.5 -60.9 20 {Invisible:true,Invulnerable:true,NoBasePlate:true,NoGravity:true,Small:true,equipment: {head:{count:1,id:"minecraft:player_head",components:{profile:{id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]}}}},Tags:["Trap"]}
execute if score *var lang matches 1 run summon minecraft:item_frame -10.5 -60 20.5 {Facing:1,Invisible:true,Item:{id:"minecraft:clay_ball",count:1,components:{custom_data:{trash:1},custom_name:{"text":"Камень","color":"gray","bold":true},max_stack_size:1}},Fixed:true}
execute if score *var lang matches 2 run summon minecraft:item_frame -10.5 -60 20.5 {Facing:1,Invisible:true,Item:{id:"minecraft:clay_ball",count:1,components:{custom_data:{trash:1},custom_name:{"text":"Rock","color":"gray","bold":true},max_stack_size:1}},Fixed:true}
execute as @e[tag=reset] run data remove entity @s interaction