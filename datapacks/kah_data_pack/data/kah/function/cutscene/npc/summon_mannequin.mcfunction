$summon minecraft:mannequin ~ ~ ~ {profile:"$(text)",Tags:["npc"],Rotation:$(Rotation),attributes:{base:0.9,id:"minecraft:scale"}}
$execute as @n[type=minecraft:mannequin,tag=npc] run function kah:cutscene/npc/set_scale $(data)
$item replace entity @n[type=minecraft:mannequin,tag=npc] armor.head from entity $(text) armor.head
