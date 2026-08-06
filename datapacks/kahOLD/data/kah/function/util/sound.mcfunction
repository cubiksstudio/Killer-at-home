$data modify storage temp pos set from entity $(target) Pos
data modify storage temp pos1 set from entity @p[team=murder] Pos
$data modify storage temp pos2 set from entity $(target) Pos
$data modify storage temp color set value $(color)
$data modify storage temp entity set value "$(show)"
execute store result storage temp duration int 1.8 run function kah:util/math/distance with storage temp
execute as @p[team=murder] at @s anchored eyes positioned ^ ^ ^1.5 run function kah:util/trail with storage temp