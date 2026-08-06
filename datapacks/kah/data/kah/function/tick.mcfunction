#----------
#кап каны
#----------

#place
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:1}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/trap_set {tag:"Trap",item:{item_name:{storage:"lang",nbt:"trap1",interpret:true},"minecraft:custom_data":{Trap:1},profile:{id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]}}}
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:2}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/smokeset {tag:"smoke"}
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:3}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/smokeset {tag:"lilsmoke"}
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:4}}}}] at @s unless entity @e[tag=noCap,distance=..2] positioned ~ ~-1.5 ~ run function kah:traps/smokeset {tag:"trap4"}
execute as @e[type=item,nbt={OnGround:1b,Item:{count:1,components:{"minecraft:custom_data":{Trap:5}}}}] at @s unless entity @e[tag=noCap,distance=..2] run function kah:traps/trap_set {item:{item_name:{storage:"lang",nbt:"trap5",interpret:true},"minecraft:custom_data":{Trap:5},"minecraft:profile":{id:[I;-128173621,-1805303365,-1158108743,-1279313879],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI2ZGUzZTY4Yzk3MTZiNGZjZTU4NjMwZGFhMTM4MmZhYTUwYWE4MzdkMDc2NGIzZGU3MGFlZjQ1YzM2MTk5NSJ9fX0="}]}},tag:"trap5"}

#pickup
execute as @a[team=kids,nbt={SelectedItem:{id:"minecraft:player_head"}}] run function kah:traps/pickup

#stone
execute as @e[type=item,nbt={OnGround:1b,Item:{components:{"minecraft:custom_data":{trash:1}}}}] at @s as @e[predicate=kah:breakable_trap,limit=5] run function kah:traps/kill

#display
execute at @e[type=minecraft:marker,tag=smoke] run function kah:traps/display/smoke
execute at @e[type=minecraft:marker,tag=lilsmoke] run function kah:traps/display/lilsmoke
execute at @e[type=minecraft:marker,tag=trap4] run particle dust{color:[0.73,0.05,0.25],scale:0.6} ~ ~ ~ 0.2 0.2 0.2 0 3 force @a[team=murder]

#trigger
execute at @e[type=minecraft:armor_stand,tag=Trap] as @a[distance=..1.1,team=kids] run function kah:traps/trap1
execute at @e[type=minecraft:marker,tag=trap4] as @a[distance=..1.4,team=kids] run function kah:traps/trap4
execute at @e[type=minecraft:armor_stand,tag=trap5] positioned ~ ~0.16 ~ as @a[distance=..0.8,team=kids] run function kah:traps/trap5

#fire
execute as @e[type=item,nbt={Item:{count:1,components:{"minecraft:custom_data":{fire:1}}}}] at @s run function kah:traps/fire
execute as @e[tag=fire] run function kah:roles/ray

execute as @a[scores={timer=..0}] run function kah:traps/clear

#timers
scoreboard players remove @a timer 1
scoreboard players remove smoke timer 1
execute if score smoke timer matches -1 run scoreboard players set smoke timer 7
execute if score var timer matches 0 run scoreboard players set var timer 400
scoreboard players remove var timer 1
scoreboard players remove @a tstart 1


#----------
#Предметы
#----------

#фонарь
execute as @a at @s run fill ~-3 ~-3 ~-3 ~3 ~3 ~3 air replace light[level=5] strict
execute as @a[nbt={SelectedItem:{id:"minecraft:lantern"}}] at @s run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 light[level=5] replace air strict

#подобор предметов
kill @e[type=item,nbt={Item:{id:"minecraft:item_frame"}}]
execute at @a[predicate=kah:lobby_or_kids] as @e[type=minecraft:item_frame,distance=..1.5] run function kah:util/item_pick_up

#блок подбора
execute at @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{team:1}}}}] as @p if entity @s[team=murder] run data merge entity @s {PickupDelay:4}
execute at @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{team:2}}}}] as @p if entity @s[team=kids] run data merge entity @s {PickupDelay:4}



#----------
#роли
#----------

#эфекты
effect give @a minecraft:saturation infinite 255 true
effect give @a[team=lobby] minecraft:instant_health 1 3

#атрибуты
execute as @a[team=lobby,scores={debug=0}] run attribute @s minecraft:scale base reset
execute as @a[team=lobby,scores={debug=0}] run attribute @s minecraft:max_health base set 20
execute as @a[team=lobby,scores={debug=0}] run attribute @s movement_speed base reset
execute as @a[team=lobby] run attribute @s minecraft:sneaking_speed base reset
execute as @a[team=lobby] run attribute @s minecraft:movement_speed base reset
execute as @a[team=kids] run attribute @s minecraft:attack_damage base set 0
execute as @a[team=kids] run attribute @s minecraft:attack_knockback base set 0
execute as @a[team=kids] run attribute @s minecraft:sneaking_speed base set 0.7

#gamemode
execute as @a[team=murder,scores={debug=..0}] unless score cutscene start matches 1 run gamemode adventure @s
execute as @a[team=lobby,scores={debug=..0}] unless score cutscene start matches 1 run gamemode adventure @s
execute as @a[team=kids,scores={debug=..0}] unless score cutscene start matches 1 run gamemode adventure @s
execute as @a[team=died,scores={debug=..0}] unless score cutscene start matches 1 run gamemode spectator

#вход в команду
execute as @a[team=] run team join lobby
#score set
execute as @a unless score @s debug matches -2147483648..2147483647 run scoreboard players set @s debug 0

#очистка инвентаря
clear @a minecraft:glass_bottle
clear @a minecraft:stick


#Маньяк
execute as @a[team=murder] run function kah:roles/mask
execute as @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{tpj:1}}}}] run function kah:roles/util/teleport
execute at @n[tag=roleShow] as @a[distance=..35] run function kah:util/role_select

#Дети
execute as @a[scores={role=1},team=kids] run function kah:util/update_hp with entity @s
execute as @a[scores={role=2}] if score var timer matches 1 run effect give @s minecraft:regeneration 1 2 true

execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run effect give @s minecraft:invisibility 12 1 false
execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run effect give @s minecraft:speed 5 1 true
execute as @a[scores={role=4},team=kids] unless score @s hp = @s hp2 if score @s tstart matches ..0 run scoreboard players set @s tstart 600
execute as @a store result score @s hp2 run scoreboard players get @s hp

execute as @a[scores={block=1..}] run function kah:roles/util/attack_block

#Dead
execute at @e[tag=DiedOnly] as @a[distance=..5,team=!died] run kill @s
execute as @a[scores={died=1..}] run function kah:roles/death
execute as @a[scores={infect=1,ready=1}] run function kah:roles/killer_tp

#воздух
execute if score var lang matches 1 as @a[scores={air=100}] run title @s subtitle "Тебе становиться плохо!"
execute if score var lang matches 2 as @a[scores={air=100}] run title @s subtitle "You're starting to feel sick!"
execute as @a[scores={air=..200}] run title @s title ""



#----------
#конец игры
#----------

execute at @e[tag=exit,type=marker] as @a[distance=..3,team=kids] run function kah:util/exit


execute unless entity @a[team=kids] if entity @a[team=murder] if score game timer matches 1.. run function kah:util/game/end

execute if entity @a[team=kids] unless entity @a[team=murder] if score game timer matches 1.. run scoreboard players set var win 2
execute if entity @a[team=kids] unless entity @a[team=murder] if score game timer matches 1.. run function kah:util/game/end

execute as @a[team=died] unless entity @a[team=kids] unless entity @a[team=murder] run tp @a 73 -19 13 180 0
execute as @a[team=died] unless entity @a[team=kids] unless entity @a[team=murder] run team join lobby

execute if score game timer matches 0 run scoreboard players set var win 3
execute if score game timer matches 0 run function kah:util/game/end


#----------                                                            !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
#барьер                         Требует переработки                    !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
#----------                                                            !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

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




#таймер
scoreboard players remove game timer 1
execute if score game timer <= overtime timer run data modify storage minecraft:temp color set value {text:"",color:red}
execute if score game timer matches 0.. run \
title @a actionbar [ \
{storage:"minecraft:temp",nbt:"color",interpret:true}, \
{"score":{"objective":"timer","name":"mgame"}} \
,":", \
{"score":{"objective":"timer","name":"sgame"}},{"score":{"objective":"timer","name":"sgame2"}} \
]
scoreboard players operation pgame timer = game timer
scoreboard players add pgame timer 20

scoreboard players operation mgame timer = pgame timer
scoreboard players operation mgame timer /= 1200 timer

scoreboard players operation pgame timer /= 20 timer
scoreboard players operation pgame timer %= 60 timer

scoreboard players operation sgame timer = pgame timer
scoreboard players operation sgame timer /= 10 timer

scoreboard players operation sgame2 timer = pgame timer
scoreboard players operation sgame2 timer %= 10 timer

#Другое
execute at @e[type=minecraft:item_frame] if score game timer <= overtime timer run particle minecraft:scrape ~ ~ ~ 0.5 0.5 0.5 4 1 force @a[team=!murder]
execute at @a[team=kids] if score game timer <= overtime timer run particle minecraft:scrape ~ ~ ~ 0.35 0.35 0.35 2 1 force @a[team=!kids]
execute at @e[type=minecraft:item_frame,x=-8,y=-42,z=14,dx=-33,dy=-100,dz=27] run particle minecraft:scrape ~ ~ ~ 0.2 0.2 0.2 1 1 force @a[team=!murder]



#----------
#Начало игры
#----------

#стандартный
execute as @a[team=murder] if score game timer matches 15000 run function kah:roles/killer_tp


scoreboard players set max plr 0
execute as @a run scoreboard players add max plr 1
scoreboard players set red plr 0
execute as @a[scores={ready=1..}] run scoreboard players add red plr 1

execute if score vote timer matches -1.. run function kah:util/vote


#----------
#Телепорты
#----------

execute at @e[tag=tpB] run particle dust{color:[0.08,0.17,0.82],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]
execute at @e[tag=tpR] run particle dust{color:[0.84,0.14,0.14],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]
execute at @e[tag=tpY] run particle dust{color:[0.98,1.0,0.16],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]


#----------
#util
#----------

scoreboard players enable @a settings
execute as @a[scores={settings=1..}] run function kah:settings/trigger
execute as @a[predicate=kah:admin,scores={op=1..}] run function kah:settings/admin/menu
execute as @e[type=minecraft:item] run data merge entity @s {Age:100}
execute as @e[type=minecraft:item,nbt={PickupDelay:32767s}] run kill @s
execute as @e[type=minecraft:mannequin,tag=npc] run rotate @s facing entity @p

#execute at @e[type=pufferfish] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.75f, 0.75f, 0.75f], translation: [-0.375f, -0.375f, -0.375f]}}
#execute at @e[type=pufferfish] run summon minecraft:interaction ~ ~ ~ {width:1.02,height:0.6}
#kill @e[type=pufferfish]

#execute at @e[type=bat] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.9f, 0.9f, 0.9f], translation: [-0.375f, -0.375f, -0.375f]}}
#execute at @e[type=bat] run setblock ~ ~ ~ minecraft:acacia_leaves[persistent=true]
#kill @e[type=bat]


execute at @e[tag=barrier] run particle minecraft:dust{color:[0.24,0.78,0.91],scale:0.6} ~ ~2 ~ 2 0.9 0.1 1 4 force
