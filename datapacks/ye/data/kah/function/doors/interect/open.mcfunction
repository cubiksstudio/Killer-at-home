playsound minecraft:block.trial_spawner.fall ambient @a ~ ~ ~
kill @n[type=minecraft:item_display,tag=lock]
kill @n[type=minecraft:interaction,tag=door]

$execute at @e[type=marker,tag=doorGate$(id)] run setblock ~ ~ ~ air