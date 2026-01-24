kill @e[type=minecraft:marker,tag=balance]

$function kah:util/repeat {rep:$(def),cmd:'summon minecraft:marker 0 0 0 {Tags:["balance"]}'}

$execute unless score *1 air matches $(rand) store result storage temp rep int 1 run random value 1..$(rand)
data modify storage temp cmd set value 'summon minecraft:marker 0 0 0 {Tags:["balance"]}'
$execute unless score *1 air matches $(rand) run function kah:util/repeat with storage temp

scoreboard players set *balance air 0
$execute as @a run scoreboard players add *balance air $(plr)
execute store result storage temp rep int 1 run scoreboard players get *balance air
$execute unless score *0 air matches $(plr) run function kah:util/repeat with storage temp