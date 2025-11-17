scoreboard players set @s ready 1
execute if entity @s[x=68,y=-27,z=-54,dx=11,dy=4,dz=12] run scoreboard players set @s ready 0
execute if entity @s[x=68,y=-27,z=-84,dx=11,dy=4,dz=12] run scoreboard players set @s ready 0

execute at @s if block ~ ~-0.2 ~ minecraft:lime_wool run scoreboard players set @s role 1
execute at @s if block ~ ~-0.2 ~ minecraft:purple_wool run scoreboard players set @s role 2
execute at @s if block ~ ~-0.2 ~ minecraft:light_blue_wool run scoreboard players set @s role 3
execute at @s if block ~ ~-0.2 ~ minecraft:light_gray_wool run scoreboard players set @s role 4
execute at @s if block ~ ~-0.2 ~ minecraft:red_wool run scoreboard players set @s role 5
execute at @s if block ~ ~-0.2 ~ minecraft:yellow_wool run scoreboard players set @s role 6

execute at @s if block ~ ~-0.2 ~ minecraft:nether_wart_block run scoreboard players set @s mrole 1
execute at @s if block ~ ~-0.2 ~ minecraft:ancient_debris run scoreboard players set @s mrole 2
execute at @s if block ~ ~-0.2 ~ minecraft:blackstone run scoreboard players set @s mrole 3
execute at @s if block ~ ~-0.2 ~ minecraft:warped_wart_block run scoreboard players set @s mrole 4

execute if entity @s[scores={role=1},team=kids] run data modify storage temp role set from storage lang role1
execute if entity @s[scores={role=2},team=kids] run data modify storage temp role set from storage lang role2
execute if entity @s[scores={role=3},team=kids] run data modify storage temp role set from storage lang role3
execute if entity @s[scores={role=4},team=kids] run data modify storage temp role set from storage lang role4
execute if entity @s[scores={role=5},team=kids] run data modify storage temp role set from storage lang role5
execute if entity @s[scores={role=6},team=kids] run data modify storage temp role set from storage lang role6

execute if entity @s[scores={mrole=1},team=murder] run data modify storage temp role set from storage lang mrole1
execute if entity @s[scores={mrole=2},team=murder] run data modify storage temp role set from storage lang mrole2
execute if entity @s[scores={mrole=3},team=murder] run data modify storage temp role set from storage lang mrole3
execute if entity @s[scores={mrole=4},team=murder] run data modify storage temp role set from storage lang mrole4



execute if score @s ready matches 0 run data modify storage temp ready set from storage lang notReady
execute if score @s ready matches 1 run data modify storage temp ready set from storage lang ready

execute if score *vote timer matches ..100 run data modify storage temp ready set value {score:{name:"*tvote",objective:"timer"},color:"#3eafcf"}

title @s actionbar [{text:"",color:"#d68b5f"},{storage:"temp",nbt:"role",bold:true,interpret:true},{text:" | ",bold:true},{storage:"minecraft:temp",nbt:"ready",bold:true,interpret:true}, \
    {text:" | ",bold:true}, \
    {score:{name:"*red",objective:"plr"},color:"#71e83a",bold:true},{text:"/",bold:true,color:"#ffffff"}, {score:{name:"*max",objective:"plr"},color:"#ad1136",bold:true} \
    ]
