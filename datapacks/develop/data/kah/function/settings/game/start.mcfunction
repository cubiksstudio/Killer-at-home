function kah:settings/op_check


execute if score start st matches 1:
    data modify storage settings Start set value {storage:"lang",nbt:"STno",interpret:true,color:"red"}
    scoreboard players set start st 1

execute if score start st matches 0:
    data modify storage settings Start set value {storage:"lang",nbt:"STyes",interpret:true,color:"green"}
    scoreboard players set start st 2

scoreboard players remove start st 1
function kah:settings/game/menu