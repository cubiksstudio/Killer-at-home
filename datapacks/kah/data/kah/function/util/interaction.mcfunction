execute as @n[type=interaction,tag=tutorial] on target run tp @s -1.0 -60 24.0 90 0
execute as @n[type=interaction,tag=exit] on target run kill @s
execute as @n[type=interaction,tag=reset] on target run function kah:tutorial/reset
execute as @n[type=interaction,tag=discord] on target run tellraw @a {"text":"\nНаш discord сервер! Нажми чтоб войти!\n","color":"green",click_event:{action:"open_url",url:"https://discord.gg/mw8WG4vwGb"}}
execute as @n[type=minecraft:interaction,tag=doorLock] on target run title @s subtitle "Дверь не открываеться!"
execute as @n[type=minecraft:interaction,tag=doorLock] on target run title @s title " "
execute if score *start help matches 1 as @n[type=interaction,tag=Start] on target run function kah:util/game/start
execute as @n[type=interaction,tag=elDown] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/down
execute as @n[type=interaction,tag=elUp] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/up
execute as @n[type=interaction,tag=door] at @s on target as @n[tag=door,type=interaction] run function kah:doors/interect/use with entity @s data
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