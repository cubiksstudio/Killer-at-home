$data modify storage minecraft:temp z set value $(z)

data modify storage minecraft:temp id set from storage minecraft:parkour count
execute store result storage minecraft:temp id int 1 run function kah:util/random with storage minecraft:temp

function kah:util/parkour/select_name with storage temp

function kah:util/parkour/place with storage minecraft:temp