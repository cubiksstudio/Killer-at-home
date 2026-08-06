advancement revoke @s only kah:interaction

as @e[distance=..10,type=minecraft:interaction,tag=Start] on target:
    if score stage main matches 5 run team join died @s
    if score stage main matches 0 if score start st matches 1 run function kah:gameloop/start_vote
    if score stage main matches 0 if score start st matches 0 run tellraw @s {storage:"lang",nbt:"startOff",interpret:true,color:red}

as @e[distance=..10,type=minecraft:interaction,tag=vote0] on target run scoreboard players set @s vote 0
as @e[distance=..10,type=minecraft:interaction,tag=vote1] on target run scoreboard players set @s vote 1
as @e[distance=..10,type=minecraft:interaction,tag=vote2] on target run scoreboard players set @s vote 2
as @e[distance=..10,type=minecraft:interaction,tag=vote3] on target run scoreboard players set @s vote 3
as @e[distance=..10,type=minecraft:interaction,tag=vote4] on target run scoreboard players set @s vote 4
as @e[distance=..10,type=minecraft:interaction,tag=vote5] on target run scoreboard players set @s vote 5
as @e[distance=..10,type=minecraft:interaction,tag=vote6] on target run scoreboard players set @s vote 6
as @e[distance=..10,type=minecraft:interaction,tag=vote7] on target run scoreboard players set @s vote 7

as @n[type=interaction,tag=settings] on target run function kah:settings/main

as @e[distance=..10,type=minecraft:interaction] run data remove entity @s interaction