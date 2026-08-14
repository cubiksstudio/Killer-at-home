function kah:settings/op_check


execute if score keys st matches 1:
    data modify storage settings Keys set value {storage:"lang",nbt:"STno",interpret:true,color:"red"}
    scoreboard players set keys st 1

execute if score keys st matches 0:
    data modify storage settings Keys set value {storage:"lang",nbt:"STyes",interpret:true,color:"green"}
    scoreboard players set keys st 2

scoreboard players remove keys st 1
function kah:settings/game/menu