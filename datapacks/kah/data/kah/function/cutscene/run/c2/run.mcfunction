scoreboard players set *cutscene start 1
function kah:cutscene/npc/clear
tag @a remove selected



summon minecraft:text_display -32.3125 -36.8125 14.25 {Tags:["temp_win_maniac"],alignment: "center", background: 0, default_background: 0b, line_width: 200, see_through: 0b, shadow: 0b, text: {bold: 1b, color: "red", extra: [{color: "white", text: "\nПобедил"}], text: "Маньяк"}, text_opacity: -1b, transformation: {left_rotation: [0.0f, 0.017458873f, 0.0f, 0.99984765f], right_rotation: [0.0f, 0.10452145f, 0.0f, 0.9945227f], scale: [2.1250005f, 2.1875005f, 1.0000012f], translation: [0.0f, 0.0f, 0.0f]}}

execute as @r[team=murder,tag=!selected] run function kah:cutscene/npc/set_name
execute as @n[type=item_display,tag=npcMarker,nbt={data:{id:8}}] unless entity @n[tag=crutch,nbt={text:""}] run function kah:cutscene/npc/summon_npc

gamemode spectator @a

function kah:cutscene/camera/tp {c:2,w:1}