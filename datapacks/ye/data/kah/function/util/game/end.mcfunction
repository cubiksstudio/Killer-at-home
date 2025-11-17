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
execute if score *var lang matches 1 if score *var win matches -1 run tellraw @a ["",{"text":"Конец игры!!! "}]
execute if score *var lang matches 2 if score *var win matches -1 run tellraw @a ["",{"text":"Game over!!! "}]
execute if score *var lang matches 1 if score *var win matches -1 run tellraw @a ["",{"text":"Оператор принудительно закончил игру!","color":"aqua"}]
execute if score *var lang matches 2 if score *var win matches -1 run tellraw @a ["",{"text":"Operator finished the game!","color":"aqua"}]
execute if score *var lang matches 1 if score *var win matches 0..1 run tellraw @a ["",{"text":"Конец игры!!! "}]
execute if score *var lang matches 1 if score *var win matches 0 run tellraw @a ["",{"text":"Дети победили!","color":"green"}]
execute if score *var lang matches 1 if score *var win matches 1 run tellraw @a ["",{"text":"Маньяк победили!","color":"red"}]
execute if score *var lang matches 2 if score *var win matches 0..1 run tellraw @a ["",{"text":"Game over!!! "}]
execute if score *var lang matches 2 if score *var win matches 0 run tellraw @a ["",{"text":"kids win!","color":"green"}]
execute if score *var lang matches 2 if score *var win matches 1 run tellraw @a ["",{"text":"Killer win!","color":"red"}]
execute if score *var lang matches 1 if score *var win matches 3 run tellraw @a ["",{"text":"Конец игры!!! "}]
execute if score *var lang matches 2 if score *var win matches 3 run tellraw @a ["",{"text":"Game over!!! "}]
execute if score *var lang matches 1 if score *var win matches 3 run tellraw @a ["",{"text":"Маньяк вышел из игры!","color":"aqua"}]
execute if score *var lang matches 2 if score *var win matches 3 run tellraw @a ["",{"text":"Killer left the game!","color":"aqua"}]
execute if score *var lang matches 1 if score *game timer matches 0 run tellraw @a ["",{"text":"Конец игры!!! "}]
execute if score *var lang matches 2 if score *game timer matches 0 run tellraw @a ["",{"text":"Game over!!! "}]
execute if score *var lang matches 1 if score *game timer matches 0 run tellraw @a ["",{"text":"Время вышло! Маньяк победил!","color":"dark_purple"}]
execute if score *var lang matches 2 if score *game timer matches 0 run tellraw @a ["",{"text":"Time's up! Killer won!","color":"dark_purple"}]
team join lobby @a