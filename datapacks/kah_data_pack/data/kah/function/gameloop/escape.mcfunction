advancement revoke @s only kah:escape
execute if score escape main matches 1.. run return 1
scoreboard players set escape main 1
function kah:maps/escape/set with storage temp
stopwatch restart minecraft:game
scoreboard players set maxTime main 90
data modify storage temp timeColor set value {text: "", color: "aqua"}
