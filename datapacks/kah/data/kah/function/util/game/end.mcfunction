scoreboard players set *var win 228
scoreboard players set @a furmur 0
scoreboard players set *game timer -1
scoreboard players set *vote timer -1
kill @e[tag=smoke]
kill @e[tag=lilsmoke]
kill @e[tag=trap4]
kill @e[tag=trap5]
team leave @a
tp @a 73 -19 13 180 0
kill @e[type=minecraft:item_frame]
kill @e[type=minecraft:item]
kill @e[type=minecraft:armor_stand,tag=Trap]
kill @e[type=minecraft:item_display,tag=lock]
clear @a
kill @e[type=minecraft:interaction,tag=door]




team join lobby @a


execute if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"gameend","interpret":true}
execute if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"gameend_en","interpret":true}

────

execute if score *var win matches 0 if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"kw","interpret":true}
execute if score *var win matches 0 if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"kw_en","interpret":true}


execute if score *var win matches 1 if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"mw","interpret":true}
execute if score *var win matches 1 if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"mw_en","interpret":true}


execute if score *var win matches 3 if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"ml","interpret":true}
execute if score *var win matches 3 if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"ml_en","interpret":true}


execute if score *var win matches -1 if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"oftg","interpret":true}
execute if score *var win matches -1 if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"oftg_en","interpret":true}

execute if score *var win matches 228 if score *var lang matches 1 run tellraw @a {"storage":"lang","nbt":"oftg","interpret":true}
execute if score *var win matches 228 if score *var lang matches 2 run tellraw @a {"storage":"lang","nbt":"oftg_en","interpret":true}