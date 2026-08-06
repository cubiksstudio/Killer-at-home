execute as @e[tag=crutch] run data modify entity @s text set from entity @s text.extra[1]
execute at @s run rotate @n[tag=crutch] ~ ~
data modify entity @n[tag=crutch] data.scale set from entity @s data.scale
execute at @s run function kah:cutscene/npc/summon_mannequin with entity @n[tag=crutch]
execute at @s as @n[type=mannequin, tag=npc] run tp @s ~ ~ ~ ~ ~
data remove entity @s Passengers
execute if entity @s[nbt={data: {sit: 1b}}] run ride @n[type=mannequin, tag=npc] mount @s
execute as @e[tag=crutch] run data modify entity @s text set value ""
