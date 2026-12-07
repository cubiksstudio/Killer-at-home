
#----------
# Игроки
#----------

if score stage main matches 0..2 run team join lobby @a

as @a:
    scoreboard players remove @s timer 1

    #plr resets
    unless score @s round = round main:
        if score stage main matches 0..2 run tp @s 73 -19 13 180 0
        if score stage main matches 3:
            team join kids @s
            tp @s 74.0 -26 -48 180 0
        if score stage main matches 4.. run team join died @s
        scoreboard players operation @s round = round main
    
    if entity @s[team=kids,predicate=!kah:unluck] run function kah:items/traps/clear

    unless score @s playerData = playerData main run function kah:util/player/reset
    clear @s[team=!kids] minecraft:stick

    #team stuff
    if entity @s[team=murder]: # murder
        clear @s minecraft:glass_bottle
        if entity @s[tag=newMurder] run function kah:gameloop/murder_start
        effect give @s minecraft:instant_health 1 10 true
        if entity @s[predicate=!kah:unluck]:
            effect clear @s minecraft:slowness
            effect clear @s minecraft:nausea
            effect clear @s minecraft:blindness
            effect clear @s minecraft:darkness
            attribute @s minecraft:attack_knockback base set 1
            attribute @s minecraft:jump_strength base reset
        
        if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tpj:1}}}}] run function kah:util/player/teleport
        if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{tpj:2}}}}] run function kah:util/player/teleport_reset

        item replace entity @s[scores={mrole=1}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[1]},item_name={translation:"item.mask",fallback:"%s mask",color:dark_red,with:[{translation:"item.mask.bear",fallback:"Bear",color:"#6b3c10",bold:true}]}]
        item replace entity @s[scores={mrole=2}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[2]},item_name={translation:"item.mask",fallback:"%s mask",color:dark_red,with:[{translation:"item.mask.fox",fallback:"Fox",color:"#d36f12",bold:true}]}]
        item replace entity @s[scores={mrole=3}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[3]},item_name={translation:"item.mask",fallback:"%s mask",color:dark_red,with:[{translation:"item.mask.frog",fallback:"Frog",color:"#2b5f0c",bold:true}]}]
        item replace entity @s[scores={mrole=4}] armor.head with minecraft:stick[item_model="minecraft:acacia_button",custom_model_data={floats:[4]},item_name={translation:"item.mask",fallback:"%s mask",color:dark_red,with:[{translation:"item.mask.rabbit",fallback:"Rabbit",color:"#b9ccd4",bold:true}]}]

        if entity @s[nbt={active_effects:[{id:"minecraft:invisibility"}]}] run item replace entity @s armor.head with air
        execute if score @s tp matches 1.. run function kah:util/player/teleport
        if score gamemode main matches 1:
            effect give @s minecraft:darkness 2 99 true
            effect give @s minecraft:glowing 2 1 true
            effect give @s minecraft:speed 2 0 true

    if entity @a[team=lobby]:
        attribute @s minecraft:scale base reset
        attribute @s minecraft:max_health base set 20
        attribute @s movement_speed base reset
        attribute @s minecraft:sneaking_speed base reset
        attribute @s minecraft:movement_speed base reset
        attribute @s minecraft:jump_strength base reset
        effect give @a minecraft:instant_health 2 10 true
    
    if score @s died matches 1.. run function kah:util/player/died
    #kids
    if entity @s[team=kids]:
        if entity @s[scores={krole=4},predicate=!kah:unluck] unless score @s hp = @s hp2 unless score gamemode main matches 3:
            effect give @s minecraft:invisibility 5 1 false
            effect give @s minecraft:unluck 30 0 true
        scoreboard players operation @s hp2 = @s hp
        if entity @s[scores={krole=2}] unless score gamemode main matches 3 if stopwatch heal 19.. run effect give @s minecraft:regeneration 1 1 true

        #Выход
        at @s[team=kids] if entity @e[tag=exit,type=marker,distance=..3] run function kah:util/player/exit

        if score gamemode main matches 1:
            effect give @s minecraft:speed 10 1 true
            attribute @s minecraft:max_health base set 1
            execute store result score @s hide run stopwatch query minecraft:game
            if stopwatch minecraft:game 60.. if score stage main matches 4..:
                effect give @s minecraft:slowness 2 10 true
                effect give @s minecraft:unluck 2 10 true
                attribute @s minecraft:jump_strength base set 0

    #block
    if entity @s[scores={block=1..}] run function kah:util/attack_block
    #lamp
    at @s:
        fill ~-3 ~-3 ~-3 ~3 ~3 ~3 air replace light[level=5] strict
        if entity @s[nbt={SelectedItem:{id:"minecraft:lantern"}}] run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 light[level=5] replace air strict

        #interaction_block
        #anchored eyes run function kah:util/player/interaction_block

    #воздух
    if entity @s[scores={air=0..}] at @s if block ~ ~-2 ~ minecraft:furnace run scoreboard players remove @s air 3
    if entity @s[x=-35,y=-45,z=188,dx=8,dy=6,dz=143] run scoreboard players remove @s air 3
    if entity @s[scores={air=..599}] run scoreboard players add @s air 2
    if entity @s[scores={air=0}]:
        effect give @s minecraft:instant_damage
        scoreboard players set @s air 200
    if entity @s[scores={air=200}]:
        title @s subtitle "Тебе становиться плохо!"
        title @s title ""

effect give @a minecraft:saturation 10 1 true

unless score debug main matches 1..:
    unless score stage main matches 4 gamemode adventure @a[team=!died]
    gamemode spectator @a[team=died]


#----------
# GameLoop
#----------

#vote
if score stage main matches 1..2:
    for i in range(8):
        scoreboard players set f"vote{(i)}" main 0
        as @a[scores={vote=i}] run scoreboard players add f"vote{(i)}" main 1
        as @e[type=text_display,tag=f"vote{(i)}"] run data modify entity @s text set value {score:{name:f"vote{(i)}",objective:"main"}}
    execute store result score temp main run stopwatch query minecraft:vote
    scoreboard players operation time main = voteTime st
    scoreboard players operation time main -= temp main
    title @a actionbar {score:{name:"time",objective:"main"},bold:true}
    if score temp main = voteTime st run function kah:gameloop/start_vote

#role select
if score stage main matches 3:
    execute at @e[tag=barrier] run particle minecraft:dust{color:[0.24,0.78,0.91],scale:0.6} ~ ~2 ~ 2 0.9 0.1 1 4 force
    scoreboard players set maxPlayers main 0
    scoreboard players set players main 0
    as @a[team=!lobby]:
        scoreboard players add maxPlayers main 1
        if score @s ready matches 1 run scoreboard players add players main 1
    as @a[team=!lobby]:
        function kah:gameloop/role_select
    unless score players main = maxPlayers main run stopwatch restart minecraft:vote
    if stopwatch vote 6..:
        data modify storage temp type set value "start"
        function kah:cutscene/play with storage temp

#game
if score stage main matches 5:
    execute store result score temp main run stopwatch query minecraft:game
    scoreboard players operation time main = maxTime main
    scoreboard players operation time main -= temp main

    scoreboard players operation seconds main = time main
    scoreboard players operation seconds main %= 60 main
    scoreboard players operation seconds2 main = seconds main
    scoreboard players operation seconds2 main %= 10 main
    scoreboard players operation seconds main /= 10 main

    scoreboard players operation minutes main = time main
    scoreboard players operation minutes main /= 60 main
    scoreboard players operation minutes2 main = minutes main
    scoreboard players operation minutes2 main %= 10 main
    scoreboard players operation minutes main /= 10 main

    if score time main = overtime st run data modify storage temp timeColor set value {text:"",color:"red"}
    if score time main <= overtime st unless score escape main matches 1:
        at @a[team=kids] run particle minecraft:falling_lava ~ ~ ~ 0.2 0 0.2 0 6 force @a[team=murder]
        at @e[type=item_display,tag=itemDisplay] run particle minecraft:scrape ~ ~ ~ 1 1 1 0 10

    title @a actionbar [{storage:"temp",nbt:"timeColor",interpret:true,bold:true},{score:{name:"minutes",objective:"main"}},{score:{name:"minutes2",objective:"main"}},":",{score:{name:"seconds",objective:"main"}},{score:{name:"seconds2",objective:"main"}}]
    
    unless score gamemode main matches 1 if stopwatch minecraft:game 30..31 as @a[team=murder] run function kah:gameloop/murder_start
    if score gamemode main matches 1 if stopwatch minecraft:game 60..61 as @a[team=murder] run function kah:gameloop/murder_start

    unless entity @a[team=kids] run function kah:gameloop/end
    unless entity @a[team=murder] run function kah:gameloop/end
    if score time main matches ..0 run function kah:gameloop/end



#----------
# Items
#----------

as @e[type=item]:
    if entity @s[nbt={OnGround:1b}] at @s run function kah:items/on_ground
    if entity @s[nbt={Item:{count:1,components:{"minecraft:custom_data":{fire:1}}}}] at @s run function kah:items/traps/fire

as @e[type=minecraft:marker,tag=trap] at @s:
    if entity @s[tag=smoke] run function kah:items/traps/display/smoke
    if entity @s[tag=lilsmoke] run function kah:items/traps/display/lilsmoke
    if entity @s[tag=fire] run function kah:items/traps/ray
as @e[type=minecraft:item_display,tag=trap] at @s:
    if entity @s[tag=trap1] as @a[distance=..0.4,team=kids] run function kah:items/traps/trap1
    if entity @s[tag=trap5] as @a[distance=..0.3,team=kids] run function kah:items/traps/trap5
    if entity @s[tag=trap4] as @a[distance=..1.2,team=kids] run function kah:items/traps/trap4

    if entity @s[tag=trap4] run particle dust{color:[0.73,0.05,0.25],scale:0.6} ~ ~ ~ 0.2 0.2 0.2 0 3 force @a[team=murder]
    if entity @s[tag=tpB] run particle dust{color:[0.08,0.17,0.82],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]
    if entity @s[tag=tpR] run particle dust{color:[0.84,0.14,0.14],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]
    if entity @s[tag=tpY] run particle dust{color:[0.98,1.0,0.16],scale:0.8} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder,scores={mrole=3..4}]



#----------
# Другое
#----------
scoreboard players enable @a settings
execute as @a[scores={settings=1..}] run function kah:settings/trigger
kill @e[type=minecraft:item,nbt={Item:{id:"minecraft:stick"}}]
execute if stopwatch minecraft:smoke 1.. run stopwatch restart smoke
execute if stopwatch minecraft:heal 20.. run stopwatch restart heal

execute at @e[type=bat] run summon minecraft:block_display ~ ~0.3 ~ {block_state: {Name: "minecraft:dead_bush"}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.9f, 0.9f, 0.9f], translation: [-0.375f, -0.375f, -0.375f]}}
execute at @e[type=bat] run setblock ~ ~ ~ minecraft:acacia_leaves[persistent=true]
kill @e[type=bat]