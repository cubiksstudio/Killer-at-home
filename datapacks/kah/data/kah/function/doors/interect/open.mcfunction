playsound minecraft:block.trial_spawner.fall ambient @a ~ ~ ~
kill @n[type=minecraft:item_display,tag=lock]
kill @n[type=minecraft:interaction,tag=door]

execute on target if score *keys help matches 0 run item replace entity @s weapon.mainhand with air

$execute at @e[tag=doorGate$(id)] run setblock ~ ~ ~ air
$kill @e[type=block_display,tag=doorGate$(id)]
