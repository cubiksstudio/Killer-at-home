tag @s add selected
tag @s add selecting
execute at @s run data modify entity @n[tag=crutch] text set value {selector: "@p[tag=selecting]"}
tag @s remove selecting
