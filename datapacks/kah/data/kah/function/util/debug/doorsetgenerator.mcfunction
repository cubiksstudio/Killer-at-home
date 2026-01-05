data modify storage temp x set from entity @n[type=marker] Pos[0]
data modify storage temp y set from entity @n[type=marker] Pos[1]
data modify storage temp z set from entity @n[type=marker] Pos[2]
data modify storage temp f set from entity @n[type=marker] data.f
data modify storage temp h set from entity @n[type=marker] data.h
data modify storage temp t set from entity @n[type=marker] data.t

function kah:util/debug/doorsetgeneratornbt with storage temp

