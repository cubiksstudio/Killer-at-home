kill @e[type=minecraft:marker,tag=balance]

function kah:util/repeat {rep:4,cmd:'summon minecraft:marker 0 0 0 {Tags:["balance"]}'}

execute store result storage temp rep int 1 run function kah:doors/keys/random {id:6}
data modify storage temp cmd set value 'summon minecraft:marker 0 0 0 {Tags:["balance"]}'
function kah:util/repeat with storage temp

scoreboard players set *balance air 0
$execute as @a run scoreboard players add *balance air $(plr)
execute store result storage temp rep int 1 run scoreboard players get *balance air
function kah:util/repeat with storage temp