function kah:cutscene/npc/clear
tag @a remove selected
kill @e[tag=camera]
summon minecraft:item_display ~ ~ ~ {Tags:["camera"],interpolation_duration:3,teleport_duration:2}