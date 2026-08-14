execute as @n[type=interaction,tag=tutorial] on target run tp @s -1.0 -60 24.0 90 0
execute as @n[type=interaction,tag=exit] on target run kill @s
execute as @n[type=interaction,tag=reset] on target run function kah:tutorial/reset
execute if score start help matches 1 as @n[type=interaction,tag=Start] on target run function kah:util/game/start
execute as @n[type=interaction,tag=settings] at @s on target run function kah:settings/main

execute as @e[tag=mapri] on target run scoreboard players set @s map 69
execute as @e[tag=map1i] on target run scoreboard players set @s map 1
execute as @e[tag=map2i] on target run scoreboard players set @s map 2
execute as @e[tag=map3i] on target run scoreboard players set @s map 3

execute as @e[tag=clasic] on target run scoreboard players set @s vote 1
execute as @e[tag=Infect] on target run scoreboard players set @s vote 2
execute as @e[tag=double] on target run scoreboard players set @s vote 3
execute as @e[tag=hide] on target run scoreboard players set @s vote 4


execute as @e[type=interaction] run data remove entity @s interaction
advancement revoke @s only kah:interaction