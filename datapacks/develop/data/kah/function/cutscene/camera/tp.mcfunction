data modify entity @n[type=minecraft:item_display,tag=camera] teleport_duration set value -100

kill @e[tag=camera]
$execute at @n[tag=camPos_c$(c)w$(w)] rotated as @n[tag=camPos_c$(c)w$(w)] run summon minecraft:item_display ~ ~ ~ {Tags:["camera"],interpolation_duration:3,teleport_duration:2}

$function kah:cutscene/waypoint/c$(c)/w$(w)