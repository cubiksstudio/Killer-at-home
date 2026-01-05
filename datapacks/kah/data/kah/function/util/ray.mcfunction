particle dust{color:[1.0,1.0,1.0],scale:0.1} ~ ~ ~ 0.01 0.01 0.01 1 1 force
execute unless entity @a[distance=..2] run return 1
execute positioned ^ ^ ^0.01 run function kah:util/ray