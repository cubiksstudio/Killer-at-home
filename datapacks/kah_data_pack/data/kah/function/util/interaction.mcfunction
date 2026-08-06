advancement revoke @s only kah:interaction
execute as @e[distance=..10, type=minecraft:interaction, tag=Start] on target run function kah:util/interaction/nested_execute_0
execute as @e[distance=..10, type=minecraft:interaction, tag=vote0] on target run scoreboard players set @s vote 0
execute as @e[distance=..10, type=minecraft:interaction, tag=vote1] on target run scoreboard players set @s vote 1
execute as @e[distance=..10, type=minecraft:interaction, tag=vote2] on target run scoreboard players set @s vote 2
execute as @e[distance=..10, type=minecraft:interaction, tag=vote3] on target run scoreboard players set @s vote 3
execute as @e[distance=..10, type=minecraft:interaction, tag=vote4] on target run scoreboard players set @s vote 4
execute as @e[distance=..10, type=minecraft:interaction, tag=vote5] on target run scoreboard players set @s vote 5
execute as @e[distance=..10, type=minecraft:interaction, tag=vote6] on target run scoreboard players set @s vote 6
execute as @e[distance=..10, type=minecraft:interaction, tag=vote7] on target run scoreboard players set @s vote 7
execute as @n[type=interaction, tag=settings] on target run function kah:settings/main
execute as @e[distance=..10, type=minecraft:interaction] run data remove entity @s interaction
