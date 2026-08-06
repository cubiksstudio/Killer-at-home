execute as @a run spectate @n[type=armor_stand,tag=camera] @s
$execute as @n[type=armor_stand,tag=camera] at @s facing entity @n[type=item_display,tag=camPos_c$(cutscene)w$(waypoint)] feet positioned ^ ^ ^$(speed) run execute rotated as @s run tp @s ~ ~ ~ $(facing)

$execute as @n[type=armor_stand,tag=camera] at @s if entity @n[type=item_display,tag=camPos_c$(cutscene)w$(waypoint),distance=..$(speed)] run function kah:cutscene/waypoint/c$(cutscene)/w$(waypoint)
$execute as @n[type=armor_stand,tag=camera] at @s if entity @n[type=item_display,tag=camPos_c$(cutscene)w$(waypoint),distance=..$(speed)] run return 1

schedule function kah:cutscene/camera/schedule 1t replace