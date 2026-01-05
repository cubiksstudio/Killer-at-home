advancement revoke @s only kah:escape
execute if score *escape map matches 1.. run return 1
scoreboard players set *escape map 1

data modify storage minecraft:temp color set value {text:"",color:aqua}
scoreboard players set *game timer 1600