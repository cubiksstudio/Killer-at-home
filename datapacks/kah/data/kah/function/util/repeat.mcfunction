$scoreboard players set *rep timer $(rep)
$execute run $(cmd)
scoreboard players operation *rep timer -= *1 air

execute if score *rep timer matches 0 run return 1

$data modify storage temp cmd set value '$(cmd)'
execute store result storage temp rep int 1 run scoreboard players get *rep timer
function kah:util/repeat with storage temp