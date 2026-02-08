execute unless entity @a[scores={furmur=1}] run team join murder @r[team=!murder]
execute as @a[scores={furmur=1}] run team join murder @s

team join kids @a[team=!murder]
execute as @a[team=kids] run attribute @s minecraft:scale base set 0.65
execute as @a[team=kids] run attribute @s minecraft:movement_speed base set .122

data modify storage temp gamemode set value {storage:"minecraft:lang",nbt:"gamemode1",interpret:true}
execute if score *var vote matches 2 run data modify storage temp gamemode set value {storage:"minecraft:lang",nbt:"gamemode2",interpret:true}
execute if score *var vote matches 3 run data modify storage temp gamemode set value {storage:"minecraft:lang",nbt:"gamemode3",interpret:true}
execute if score *var vote matches 4 run data modify storage temp gamemode set value {storage:"minecraft:lang",nbt:"gamemode4",interpret:true}

execute if score *var vote matches 2 as @e[tag=Infect] on target run scoreboard players set *var infect 1
execute if score *var vote matches 3 as @e[tag=double] on target unless entity @a[scores={furmur=1}] run team join murder @r[team=!murder,sort=random]

scoreboard players set *var vote 0

scoreboard players set *kids stat 0
execute as @a[team=kids] run scoreboard players add *kids stat 1

tp @a[team=murder] 74.0 -26 -77.5 -180 0
execute as @a[team=kids] run tp @s 74.0 -26 -47.5 -180 0