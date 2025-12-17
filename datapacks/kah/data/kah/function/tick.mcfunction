#----------
#кап каны
#----------

execute if score *var lang matches 1 as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:1}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/trap_set {tag:"Trap",item:{item_name:{storage:"lang",nbt:"trap1",interpret:true},"minecraft:custom_data":{Trap:1},profile:{id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]}}}
execute as @a[team=kids] if items entity @s container.* minecraft:player_head[minecraft:custom_data={Trap:1}] run function kah:traps/trap1
execute as @a[team=kids] if items entity @s container.* minecraft:player_head[minecraft:custom_data={Trap:5}] run function kah:traps/trap5

execute at @e[type=minecraft:armor_stand,tag=Trap] as @a[distance=..1.1,team=kids] run function kah:traps/trap1
execute as @e[tag=Trap] unless items entity @s armor.head minecraft:player_head run kill @s
execute as @e[tag=trap5] unless items entity @s armor.head minecraft:player_head run kill @s

execute as @e[type=item,nbt={OnGround:1b,Item:{components:{"minecraft:custom_data":{trash:1}}}}] at @s as @e[tag=Trap,distance=..1.3,limit=5] run data modify entity @s Tags append value die
execute as @e[tag=die] run function kah:traps/kill

scoreboard players remove @a timer 1
execute as @a[scores={timer=0}] run function kah:traps/clear

execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:2}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/smokeset {tag:"smoke"}
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:3}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/smokeset {tag:"lilsmoke"}

execute at @e[tag=smoke] run particle minecraft:campfire_signal_smoke ~ ~ ~ 2.1 1.3 2.1 0.01 20 force @a[team=kids]
execute at @e[tag=smoke] if score *smoke timer matches 0 run particle minecraft:campfire_cosy_smoke ~ ~ ~ 2.3 1.3 2.3 0 4 force @a[team=murder]
execute at @e[tag=smoke] as @a[team=murder,distance=..5.2] run effect give @s invisibility 1 1 true

execute at @e[tag=lilsmoke] if score *smoke timer matches 0 run particle minecraft:dust{color:[0.87,0.87,0.87],scale:0.6} ~ ~ ~ 0.6 0.8 0.6 0 1 force @a[team=kids]
execute at @e[tag=lilsmoke] run particle minecraft:dust{color:[0.87,0.87,0.87],scale:0.6} ~ ~ ~ 0.6 0.8 0.6 0 1 force @a[team=murder]
execute at @e[tag=lilsmoke] as @a[team=murder,scores={mrole=2},distance=..2.2] run effect give @s invisibility 1 1 true

scoreboard players remove *smoke timer 1
execute if score *smoke timer matches -1 run scoreboard players set *smoke timer 7


execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:4}}}}] at @s unless entity @e[tag=noCap,distance=..2] positioned ~ ~-1.5 ~ run function kah:traps/smokeset {tag:"trap4"}

execute at @e[type=minecraft:marker,tag=trap4] as @a[distance=..1.4,team=kids] run function kah:traps/trap4
execute at @e[type=minecraft:marker,tag=trap4] run particle dust{color:[0.73,0.05,0.25],scale:0.6} ~ ~ ~ 0.2 0.2 0.2 0 3 force @a[team=murder]

execute if score *var lang matches 1 as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:5}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/trap_set {item:{item_name:{storage:"lang",nbt:"trap3",interpret:true},"minecraft:custom_data":{Trap:5},"minecraft:profile":{id:[I;-128173621,-1805303365,-1158108743,-1279313879],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI2ZGUzZTY4Yzk3MTZiNGZjZTU4NjMwZGFhMTM4MmZhYTUwYWE4MzdkMDc2NGIzZGU3MGFlZjQ1YzM2MTk5NSJ9fX0="}]}},tag:"trap5"}

execute at @e[type=minecraft:armor_stand,tag=trap5] positioned ~ ~0.16 ~ as @a[distance=..0.8,team=kids] run function kah:traps/trap5

execute as @e[type=item,nbt={Item:{count:1,components:{"minecraft:custom_data":{fire:1}}}}] at @s run summon marker ~ ~ ~ {Tags:["newfire"]}
execute as @e[tag=newfire,type=marker] at @s positioned as @p[team=murder] rotated as @p[team=murder] run tp @s ~ ~1.43 ~ ~ ~ 
tag @e[tag=newfire] add fire
tag @e[tag=newfire] remove newfire
kill @e[type=item,nbt={Item:{count:1,components:{"minecraft:custom_data":{fire:1}}}}]
execute as @e[tag=fire] run function kah:roles/ray



#----------
#Предметы
#----------

execute as @a at @s run fill ~-3 ~-3 ~-3 ~3 ~3 ~3 air replace light[level=5]
execute as @a[nbt={SelectedItem:{id:"minecraft:lantern"}}] at @s run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 light[level=5] replace air



#----------
#Предметы
#----------
kill @e[type=item,nbt={Item:{id:"minecraft:item_frame"}}]
execute at @a[team=kids] as @e[type=minecraft:item_frame,distance=..1.5,tag=!sky] run data merge entity @s {Fixed:false}
execute at @a[team=lobby] as @e[type=minecraft:item_frame,distance=..1.5,tag=!sky] run data merge entity @s {Fixed:false}
execute at @a[team=kids] as @e[type=minecraft:item_frame,distance=..1.5,tag=!sky] run damage @s 100 minecraft:player_attack
execute at @a[team=lobby] as @e[type=minecraft:item_frame,distance=..1.5,tag=!sky] run damage @s 100 minecraft:player_attack

execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:trial_key"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:ominous_trial_key"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:clay_ball"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:sweet_berries"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:glow_berries"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=murder] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:cookie"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=kids] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:stone_axe"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=kids] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:player_head"}}] run data merge entity @s {PickupDelay:4}
execute at @a[team=kids] as @e[type=item,distance=..5,nbt={Item:{id:"minecraft:potion"}}] run data merge entity @s {PickupDelay:4}


#----------
#лобби
#----------

execute as @e[tag=creator] run data remove entity @s interaction
execute as @e[tag=tutorial] on target run tp @s -1.0 -60 24.0 90 0
execute as @e[tag=tutorial] run data remove entity @s interaction

spawnpoint @a 73 -19 13 180 0
execute as @e[tag=exit,type=marker] on target run kill @s
execute as @e[tag=exit,type=marker] run data remove entity @s interaction

execute as @e[tag=reset] on target run function kah:tutorial/reset

effect give @a[team=lobby] minecraft:instant_health 1 3
effect give @a minecraft:saturation infinite 255 true
execute as @a[team=lobby,scores={debug=0}] run attribute @s minecraft:scale base reset
execute as @a[team=lobby,scores={debug=0}] run attribute @s minecraft:max_health base set 20
execute as @a[team=lobby,scores={debug=0}] run attribute @s movement_speed base reset
execute as @a[team=] run team join lobby
execute as @a unless score @s debug matches -2147483648..2147483647 run scoreboard players set @s debug 0
clear @a minecraft:glass_bottle

execute as @e[tag=discord] on target run tellraw @a ""
execute if score *var lang matches 1 as @e[tag=discord] on target run tellraw @a {"text":"Наш discord сервер! Нажми чтоб войти!","color":"green",click_event:{action:"open_url",url:"https://discord.gg/mw8WG4vwGb"}}
execute if score *var lang matches 2 as @e[tag=discord] on target run tellraw @a {"text":"Our discord server! Click to join!","color":"green",click_event:{action:"open_url",url:"https://discord.gg/mw8WG4vwGb"}}
execute as @e[tag=discord] on target run tellraw @a ""
execute as @e[tag=discord] run data remove entity @s interaction

execute as @e[tag=Ru] on target run scoreboard players set *var lang 1
execute as @e[tag=Ru] run data remove entity @s interaction
execute as @e[tag=En] on target run scoreboard players set *var lang 2
execute as @e[tag=En] run data remove entity @s interaction


#----------
#роли
#----------

#gamemode
execute as @a[team=murder,scores={debug=..0}] unless score *cutscene start matches 1 run gamemode adventure @s
execute as @a[team=lobby,scores={debug=..0}] unless score *cutscene start matches 1 run gamemode adventure @s
execute as @a[team=kids,scores={debug=..0}] unless score *cutscene start matches 1 run gamemode adventure @s
execute as @a[team=died,scores={debug=..0}] unless score *cutscene start matches 1 run gamemode spectator
execute as @a[team=kids] run attribute @s minecraft:sneaking_speed base set 0.7
execute as @a[team=lobby] run attribute @s minecraft:sneaking_speed base reset
execute as @a[team=lobby] run attribute @s minecraft:movement_speed base reset
clear @a minecraft:stick

#Маньяк
execute as @a[team=murder] run function kah:roles/mask

execute as @a[x=14,y=-57,z=10,dx=-6,dy=-4,dz=11,team=murder] if score *var map matches 1 run tp @s 11.5 -44 15.0
execute as @a[x=14,y=-57,z=10,dx=-6,dy=-4,dz=11,team=murder] if score *var map matches 2 run tp @s -29.4 -36 190.0 90 0


execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] if score *var map matches 1 positioned as @n[tag=m1tpB] rotated as @s run tp @s ~ ~ ~ ~ ~
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] if score *var map matches 1 positioned as @n[tag=m1tpR] rotated as @s run tp @s ~ ~ ~ ~ ~
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] if score *var map matches 1 positioned as @n[tag=m1tpY] rotated as @s run tp @s ~ ~ ~ ~ ~

execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] if score *var map matches 2 positioned as @n[tag=m2tpB] rotated as @s run tp @s ~ ~ ~ ~ ~
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] if score *var map matches 2 positioned as @n[tag=m2tpR] rotated as @s run tp @s ~ ~ ~ ~ ~
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] if score *var map matches 2 positioned as @n[tag=m2tpY] rotated as @s run tp @s ~ ~ ~ ~ ~

execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:1}}}}] run item replace entity @s weapon.mainhand with minecraft:tube_coral[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.crimson_forest.mood"},use_remainder={id:"minecraft:tube_coral",components:{custom_data:{tp:1}}},item_name={storage:"lang",nbt:"tp1",interpret:true}]
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:2}}}}] run item replace entity @s weapon.mainhand with minecraft:fire_coral[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.warped_forest.mood"},use_remainder={id:"minecraft:fire_coral",components:{custom_data:{tp:2}}},item_name={storage:"lang",nbt:"tp2",interpret:true}]
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tp:3}}}}] run item replace entity @s weapon.mainhand with minecraft:horn_coral_fan[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.nether_wastes.mood"},use_remainder={id:"minecraft:horn_coral_fan",components:{custom_data:{tp:3}}},item_name={storage:"lang",nbt:"tp3",interpret:true}]



#Дети
execute if score *var lang matches 1 as @a[scores={air=..200}] run title @s subtitle "Тебе становиться плохо!"
execute if score *var lang matches 2 as @a[scores={air=..200}] run title @s subtitle "You're starting to feel sick!"
execute as @a[scores={air=..200}] run title @s title ""
execute as @a[scores={role=1},team=kids] run function kah:util/update_hp with entity @s

execute as @a[scores={role=2}] if score *var timer matches 1 run effect give @s minecraft:regeneration 1 2 true
execute if score *var timer matches 0 run scoreboard players set *var timer 400
scoreboard players remove *var timer 1
execute as @a[team=kids] run attribute @s minecraft:attack_damage base set 0

execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run effect give @s minecraft:invisibility 12 1 false
execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run effect give @s minecraft:speed 5 1 true
execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run scoreboard players set @s tstart 600
execute as @a store result score @s hp2 run scoreboard players get @s hp
scoreboard players remove @a tstart 1

execute as @a[scores={block=1..}] run function kah:roles/util/attack_block

#мёртвые
execute as @a[scores={died=1}] if entity @a[team=murder] run team join died
execute as @a[scores={died=1}] if entity @a[team=lobby] run team join lobby

execute as @a[team=died] if score *var infect matches 1 run gamemode adventure @s
execute as @a[team=died] if score *var infect matches 1 run give @s minecraft:stone_axe
execute as @a[team=died] if score *var infect matches 1 if score *var infect matches 1 run team join murder @s
execute at @e[tag=DiedOnly] as @a[distance=..5,team=!died] run kill @s
execute as @a[scores={died=1},team=!murder] run teleport @s 73 -19 13 180 0
execute as @a[scores={died=1},team=died] if score *var map matches 1 run teleport @s -21.0 -13.0 16.0 180 0
execute as @a[scores={died=1},team=died] if score *var map matches 2 run tp @s -29.0 -13 225.0 180 0
scoreboard players set @a[scores={died=1..}] died 0


#----------
#конец игры
#----------

execute at @e[tag=exit,type=marker] as @a[distance=..3,team=kids] run scoreboard players set *var win 0
execute at @e[tag=exit,type=marker] as @a[distance=..3,team=kids] run clear @s
execute at @e[tag=exit,type=marker] as @a[distance=..3,team=kids] run kill @s



execute unless entity @a[team=kids] if entity @a[team=murder] run scoreboard players set *var win 1
#execute unless entity @a[team=kids] if entity @a[team=murder] run function kah:util/game/end

execute if entity @a[team=kids] unless entity @a[team=murder] run scoreboard players set *var win 2
#execute if entity @a[team=kids] unless entity @a[team=murder] run function kah:util/game/end

execute as @a[team=died] unless entity @a[team=kids] unless entity @a[team=murder] run tp @a 73 -19 13 180 0
execute as @a[team=died] unless entity @a[team=kids] unless entity @a[team=murder] run team join lobby

execute if score *game timer matches 0 run scoreboard players set *var win 3
execute if score *game timer matches 0 run function kah:util/game/end


#----------
#барьер
#----------

execute as @a[team=!died,x=-140,y=-5,z=-140,dx=196,dy=1000,dz=1000,scores={debug=..0}] at @s run teleport @s 73 -19 13 180 0
execute as @a[x=-140,y=0,z=-140,dx=196,dy=1,dz=250,scores={debug=..0}] at @s run tp ~ ~-2 ~
execute as @a[x=-140,y=-62,z=-140,dx=196,dy=1,dz=250,scores={debug=..0}] at @s run tp ~ ~2 ~
execute as @a[x=-140,y=-140,z=79,dx=196,dy=170,dz=1,scores={debug=..0}] at @s run tp ~ ~ ~-2
execute as @a[x=-140,y=-140,z=-48,dx=196,dy=170,dz=1,scores={debug=..0}] at @s run tp ~ ~ ~2
execute as @a[x=-61,y=-140,z=-140,dx=1,dy=170,dz=250,scores={debug=..0}] at @s run tp ~2 ~ ~
execute as @a[x=52,y=-140,z=-140,dx=1,dy=170,dz=250,scores={debug=..0}] at @s run tp ~-2 ~ ~

execute as @a[x=20,y=3,z=127,dx=-100,dy=3,dz=110,scores={debug=..0}] at @s run tp ~ ~-2 ~
execute as @a[x=20,y=-62,z=127,dx=-100,dy=3,dz=110,scores={debug=..0}] at @s run tp ~ ~2 ~
execute as @a[x=20,y=3,z=235,dx=-100,dy=-170,dz=3,scores={debug=..0}] at @s run tp ~ ~ ~-2
execute as @a[x=20,y=3,z=127,dx=-100,dy=-170,dz=3,scores={debug=..0}] at @s run tp ~ ~ ~2
execute as @a[x=-75,y=4,z=127,dx=2,dy=-170,dz=110,scores={debug=..0}] at @s run tp ~2 ~ ~
execute as @a[x=20,y=4,z=127,dx=2,dy=-170,dz=110,scores={debug=..0}] at @s run tp ~-2 ~ ~


#----------
#игра
#----------

#вентиляция
execute as @a[scores={air=0..}] at @s if block ~ ~-2 ~ minecraft:furnace run scoreboard players remove @s air 2
execute as @a[x=-35,y=-45,z=188,dx=8,dy=6,dz=143] run scoreboard players remove @s air 2
execute as @a[scores={air=..599}] run scoreboard players add @s air 1
execute as @a[scores={air=0}] run effect give @s minecraft:instant_damage
execute as @a[scores={air=0}] run scoreboard players set @s air 100




#Скорборды
execute if score *var start matches 0.. run scoreboard players remove *var start 1

#таймер
scoreboard players remove *game timer 1
execute if score *game timer matches 0.. run \
title @a actionbar [ \
{"score":{"objective":"timer","name":"*mgame"}} \
,":", \
{"score":{"objective":"timer","name":"*sgame"}},{"score":{"objective":"timer","name":"*sgame2"}} \
]
scoreboard players operation *sgame timer = *game timer
scoreboard players add *sgame timer 20
scoreboard players operation *sgame timer /= *20 timer
scoreboard players operation *sgame timer %= *60 timer
scoreboard players operation *sgame timer /= *10 timer

scoreboard players operation *sgame2 timer = *game timer
scoreboard players add *sgame2 timer 20
scoreboard players operation *sgame2 timer /= *20 timer
scoreboard players operation *sgame2 timer %= *60 timer
scoreboard players operation *sgame2 timer %= *10 timer

scoreboard players operation *mgame timer = *game timer
scoreboard players add *mgame timer 20
scoreboard players operation *mgame timer /= *1200 timer

#Другое
execute at @e[type=minecraft:item_frame] if score *game timer matches 0..3600 run particle minecraft:scrape ~ ~ ~ 0.5 0.5 0.5 4 1 force @a[team=!murder]
execute at @a[team=kids] if score *game timer matches 0..3600 run particle minecraft:scrape ~ ~ ~ 0.35 0.35 0.35 3 1 force @a[team=!kids]
execute at @e[type=minecraft:item_frame,x=-8,y=-42,z=14,dx=-33,dy=-100,dz=27] run particle minecraft:scrape ~ ~ ~ 0.2 0.2 0.2 1 1 force @a[team=!murder]

execute if score *var lang matches 1 as @e[type=minecraft:interaction,tag=doorLock] on target run title @s subtitle "Дверь не открываеться!"
execute if score *var lang matches 2 as @e[type=minecraft:interaction,tag=doorLock] on target run title @s subtitle "The door didn't open!"
execute as @e[type=minecraft:interaction,tag=doorLock] on target run title @s title " "
execute as @e[tag=doorLock] run data remove entity @s interaction
#clear @a minecraft:player_head[!minecraft:custom_data={Trap:1}]



#----------
#Начало игры
#----------

#стандартный
execute as @a[team=murder] if score *var map matches 1 if score *var start matches 0 run tp @s 11.5 -44 15.0
execute as @a[team=murder] if score *var map matches 2 if score *var start matches 0 run tp @s -29.4 -36 190.0 90 0
execute as @a[team=murder] if score *var start matches 0 run execute as @a[team=murder] run function kah:roles/give_killer
execute as @e[tag=Start] on target run function kah:util/game/start

scoreboard players set *max plr 0
execute as @a run scoreboard players add *max plr 1
scoreboard players set *red plr 0
execute as @a[scores={ready=1..}] run scoreboard players add *red plr 1

execute if score *vote timer matches -1.. run function kah:util/vote
execute if score *var vote matches 1.. run function kah:util/game/after_vote


#----------
#Телепорты
#----------

execute at @e[tag=tpB] run particle dust{color:[0.08,0.17,0.82],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder]
execute at @e[tag=tpR] run particle dust{color:[0.84,0.14,0.14],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder]
execute at @e[tag=tpY] run particle dust{color:[0.98,1.0,0.16],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder]


#----------
#лифт
#----------
execute as @e[tag=elDown] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/down
execute as @e[tag=elUp] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/up


#----------
#util
#----------

execute as @e[tag=door,type=interaction] at @s on target as @n[tag=door,type=interaction] run function kah:doors/interect/use with entity @s data
function kah:util/trigger
execute as @e[type=minecraft:item] run data merge entity @s {Age:100}
execute as @e[type=minecraft:item,nbt={PickupDelay:32767s}] run kill @s
particle minecraft:effect -1.204 -50.2 0.205 0.2 0.7 0.2 0.5 1 normal


execute at @e[type=pufferfish] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.75f, 0.75f, 0.75f], translation: [-0.375f, -0.375f, -0.375f]}}
execute at @e[type=pufferfish] run summon minecraft:interaction ~ ~ ~ {width:1.02,height:0.6}
kill @e[type=pufferfish]

#execute at @e[type=bat] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.9f, 0.9f, 0.9f], translation: [-0.375f, -0.375f, -0.375f]}}
#execute at @e[type=bat] run setblock ~ ~ ~ minecraft:acacia_leaves[persistent=true]
#kill @e[type=bat]


execute at @e[tag=barrier] run particle minecraft:dust{color:[0.24,0.78,0.91],scale:0.6} ~ ~2 ~ 2 0.9 0.1 1 4 force