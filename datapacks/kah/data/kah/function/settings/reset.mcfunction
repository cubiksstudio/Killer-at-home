data modify storage settings MaxTimer set value {text:"13:00",color:yellow}
scoreboard players set *maxGame timer 15600
data modify storage settings OverTime set value {text:"3:00",color:yellow}
scoreboard players set *overtime timer 3601
data modify storage settings Keys set value {storage:"lang",nbt:"STno",interpret:true}
scoreboard players set *keys help 0
data modify storage settings Start set value {storage:"lang",nbt:"STyes",interpret:true}
scoreboard players set *start help 1
data modify storage settings items set value {storage:"lang",nbt:"STyes",interpret:true}
scoreboard players set *items help 1