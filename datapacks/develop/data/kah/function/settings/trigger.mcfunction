execute if score @s settings matches 9999 run function kah:settings/main
execute if score @s settings matches 1 run function kah:settings/game/menu
execute if score @s settings matches 2 run function kah:settings/admin/menu
execute if score @s settings matches 3 run tellraw @s "3"
execute if score @s settings matches 4 run function kah:settings/game/change_time
execute if score @s settings matches 5 run function kah:settings/game/change_overtime
execute if score @s settings matches 6 run function kah:settings/game/keys
execute if score @s settings matches 7 run function kah:settings/game/start
execute if score @s settings matches 8 run function kah:settings/game/items
execute if score @s settings matches 9 run function kah:settings/game/lang
execute if score @s settings matches 10 run function kah:settings/game/change_vote

execute if score @s settings matches 101 run function kah:settings/admin/end

execute if score @s settings matches 1001 run function kah:lang/ru
execute if score @s settings matches 1002 run function kah:lang/debug
execute if score @s settings matches 1000..1100 run function kah:settings/game/lang

scoreboard players reset @s settings