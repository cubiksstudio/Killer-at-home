$function kah:util/balance {def:$(def),plr:$(plr),rand:$(rand)}
scoreboard players set *temp air 0
execute as @e[tag=balance] run scoreboard players add *temp air 1
execute store result storage temp amount int 1 run scoreboard players get *temp air
$data modify storage temp slot set value "$(slot)"
$data modify storage temp type set value "$(type)"
$data modify storage temp name set value $(name)
$data modify storage temp data set value '$(data)'
function kah:roles/util/give_item with storage temp