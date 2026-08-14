function kah:settings/op_check


execute if score items st matches 1:
    data modify storage settings items set value {storage:"lang",nbt:"STno",interpret:true,color:"red"}
    scoreboard players set items st 1

execute if score items st matches 0:
    data modify storage settings items set value {storage:"lang",nbt:"STyes",interpret:true,color:"green"}
    scoreboard players set items st 2

scoreboard players remove items st 1
function kah:settings/game/menu