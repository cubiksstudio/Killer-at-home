execute if score @s settings matches 1 run function kah:settings/game/menu
execute if score @s settings matches 2 run tellraw @s "2"
execute if score @s settings matches 3 run tellraw @s "3"
execute if score @s settings matches 4 run function kah:settings/game/change_time
execute if score @s settings matches 5 run function kah:settings/game/change_overtime
execute if score @s settings matches 6 run function kah:settings/game/keys



scoreboard players reset @s settings