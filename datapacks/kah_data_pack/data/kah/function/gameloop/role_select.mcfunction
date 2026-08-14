scoreboard players set @s ready 1
execute if entity @s[x=68, y=-27, z=-54, dx=11, dy=4, dz=12] run scoreboard players set @s ready 0
execute if entity @s[x=68, y=-27, z=-84, dx=11, dy=4, dz=12] run scoreboard players set @s ready 0
execute at @s run function kah:gameloop/role_select/nested_execute_0
execute if score @s ready matches 0 run data modify storage temp ready set value {interpret: true, storage: "lang", nbt: "notReady", color: "red"}
execute if score @s ready matches 1 run data modify storage temp ready set value {interpret: true, storage: "lang", nbt: "ready", color: "green"}
execute if entity @s[scores={krole=1}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role1", color: "green"}
execute if entity @s[scores={krole=2}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role2", color: "dark_purple"}
execute if entity @s[scores={krole=3}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role3", color: "aqua"}
execute if entity @s[scores={krole=4}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role4", color: "gray"}
execute if entity @s[scores={krole=5}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role5", color: "red"}
execute if entity @s[scores={krole=6}, team=kids] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "role6", color: "yellow"}
execute if entity @s[scores={mrole=1}, team=murder] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "mrole1", color: "#380000"}
execute if entity @s[scores={mrole=2}, team=murder] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "mrole2", color: "#2B150C"}
execute if entity @s[scores={mrole=3}, team=murder] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "mrole3", color: "#1C1714"}
execute if entity @s[scores={mrole=4}, team=murder] run data modify storage temp role set value {interpret: true, storage: "lang", nbt: "mrole4", color: "#0A3326"}
execute if entity @s[team=kids] run function kah:gameloop/role_select/nested_execute_2
execute if entity @s[team=murder] run function kah:gameloop/role_select/nested_execute_3
effect give @a instant_health 1 10 true
execute if score players main = maxPlayers main run function kah:gameloop/role_select/nested_execute_4
title @s actionbar ["", {storage: "temp", nbt: "role", bold: true, interpret: true}, {text: " | ", bold: true}, {storage: "minecraft:temp", nbt: "ready", bold: true, interpret: true}, {text: " | ", bold: true}, {score: {name: "players", objective: "main"}, color: "#71e83a", bold: true}, {text: "/", bold: true, color: "#ffffff"}, {score: {name: "maxPlayers", objective: "main"}, color: "#ad1136", bold: true}]
