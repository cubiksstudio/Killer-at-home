$execute store result score *temp air run function kah:doors/keys/list_size {map:$(map),key:$(key)}
scoreboard players operation *temp air += *1 air
$execute store result storage keypos map$(map).key$(key).count int 1 run scoreboard players get *temp air
$data modify storage keypos map$(map).key$(key).list append from entity @s Pos