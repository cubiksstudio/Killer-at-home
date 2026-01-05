scoreboard players set *cutscene start 1
function kah:cutscene/npc/clear
tag @a remove selected

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:0}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:1}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:2}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:3}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:4}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:5}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=kids,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:6}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

execute as @r[team=murder,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:7}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

gamemode spectator @a

execute store result storage temp map int 1 run scoreboard players get *var map
function kah:maps/set with storage temp

function kah:cutscene/camera/tp {c:1,w:1}