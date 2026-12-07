$execute unless data storage minecraft:itempos map$(map).key$(key) run return 1

$data modify storage temp map set value $(map)
$data modify storage temp key set value '$(key)'
$data modify storage temp item set from block $(x) -13 6 Items[$(id)]

execute store result storage temp id int 1 run function kah:doors/keys/list_size with storage temp
execute store result storage temp id int 1 run function kah:doors/keys/random with storage temp
function kah:doors/keys/select_pos with storage temp

execute store result storage minecraft:temp rot double 0.1 run random value -1800..1800
execute store result storage minecraft:temp offX double 0.0001 run random value -500..500
execute store result storage minecraft:temp offZ double 0.0001 run random value -500..500

data modify storage temp x set from storage temp Pos[0]
data modify storage temp y set from storage temp Pos[1]
data modify storage temp z set from storage temp Pos[2]

function kah:doors/keys/summon_item with storage temp