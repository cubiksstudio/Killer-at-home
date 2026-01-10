scoreboard players set *cutscene start 1
function kah:cutscene/npc/clear
tag @a remove selected



execute as @r[team=murder,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:8}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

gamemode spectator @a

execute store result storage temp map int 1 run scoreboard players get *var map
function kah:maps/set with storage temp

function kah:cutscene/camera/tp {c:2,w:1}