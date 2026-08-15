scoreboard players set @s ready 1
if entity @s[x=68,y=-27,z=-54,dx=11,dy=4,dz=12] run scoreboard players set @s ready 0
if entity @s[x=68,y=-27,z=-84,dx=11,dy=4,dz=12] run scoreboard players set @s ready 0

at @s:
    if block ~ ~-0.2 ~ minecraft:lime_wool run scoreboard players set @s krole 1
    if block ~ ~-0.2 ~ minecraft:purple_wool run scoreboard players set @s krole 2
    if block ~ ~-0.2 ~ minecraft:light_blue_wool run scoreboard players set @s krole 3
    if block ~ ~-0.2 ~ minecraft:light_gray_wool run scoreboard players set @s krole 4
    if block ~ ~-0.2 ~ minecraft:red_wool run scoreboard players set @s krole 5
    if block ~ ~-0.2 ~ minecraft:yellow_wool run scoreboard players set @s krole 6  

    if block ~ ~-0.2 ~ minecraft:nether_wart_block run scoreboard players set @s mrole 1
    if block ~ ~-0.2 ~ minecraft:ancient_debris run scoreboard players set @s mrole 2
    if block ~ ~-0.2 ~ minecraft:blackstone run scoreboard players set @s mrole 3
    if block ~ ~-0.2 ~ minecraft:warped_wart_block run scoreboard players set @s mrole 4  

if score @s ready matches 0 run data modify storage temp ready set value {interpret:true,storage:"lang",nbt:"notReady",color:"red"}
if score @s ready matches 1 run data modify storage temp ready set value {interpret:true,storage:"lang",nbt:"ready",color:"green"}


if entity @s[scores={krole=1},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role1",color:"green"}
if entity @s[scores={krole=2},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role2",color:"dark_purple"}
if entity @s[scores={krole=3},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role3",color:"aqua"}
if entity @s[scores={krole=4},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role4",color:"gray"}
if entity @s[scores={krole=5},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role5",color:"red"}
if entity @s[scores={krole=6},team=kids] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"role6",color:"yellow"}

if entity @s[scores={mrole=1},team=murder] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"mrole1",color:"#380000"}
if entity @s[scores={mrole=2},team=murder] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"mrole2",color:"#2B150C"}
if entity @s[scores={mrole=3},team=murder] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"mrole3",color:"#1C1714"}
if entity @s[scores={mrole=4},team=murder] run data modify storage temp role set value {interpret:true,storage:"lang",nbt:"mrole4",color:"#0A3326"}

if entity @s[team=kids]:
    attribute @s minecraft:scale base set 0.65
    attribute @s minecraft:movement_speed base set .122
    attribute @s minecraft:sneaking_speed base set .112
    attribute @s minecraft:max_health base set 20
    attribute @s minecraft:attack_damage base set 0
    attribute @s minecraft:attack_knockback base set 0
    attribute @s minecraft:sneaking_speed base set 0.75

    if entity @s[scores={krole=1}]:
        attribute @s minecraft:max_health base set 60
    if entity @s[scores={krole=2}]:
        attribute @s minecraft:max_health base set 24
    if entity @s[scores={krole=3}]:
        attribute @s minecraft:max_health base set 3
        attribute @s minecraft:scale base set 0.5
        attribute @s minecraft:movement_speed base set .143
    #if entity @s[scores={krole=5}]:
    #if entity @s[scores={krole=6}]:
    
if entity @s[team=murder]:
    attribute @s minecraft:max_health base set 20
    attribute @s minecraft:attack_damage base reset
    if entity @s[scores={mrole=2}] run attribute @s minecraft:movement_speed base set .138
    if entity @s[scores={mrole=4}] run attribute @s minecraft:movement_speed base set .131


effect give @a instant_health 1 10 true
effect clear invisibility
    

if score players main = maxPlayers main:
    execute store result score temp main run stopwatch query minecraft:vote
    scoreboard players set time main 6
    scoreboard players operation time main -= temp main
    data modify storage temp ready set value {score:{name:"time",objective:"main"},color:"#3eafcf"}

title @s actionbar ["",{storage:"temp",nbt:"role",bold:true,interpret:true},{text:" | ",bold:true},{storage:"minecraft:temp",nbt:"ready",bold:true,interpret:true}, \
    {text:" | ",bold:true}, \
    {score:{name:"players",objective:"main"},color:"#71e83a",bold:true},{text:"/",bold:true,color:"#ffffff"}, {score:{name:"maxPlayers",objective:"main"},color:"#ad1136",bold:true} \
    ]
