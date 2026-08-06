scoreboard players set cutscene start 1
function kah:cutscene/npc/clear
tag @a remove selected
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 9}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 10}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 11}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 12}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 13}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
execute as @r[team=kids, tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display, tag=npcMarker, nbt={data: {id: 14}}] unless entity @n[tag=crutch, nbt={text: ""}] run function kah:cutscene/npc/summon_npc
gamemode spectator @a
function kah:cutscene/camera/tp {c: 3, w: 1}
