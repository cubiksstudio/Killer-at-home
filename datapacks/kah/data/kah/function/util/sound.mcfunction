$data modify storage temp pos set from entity $(target) Pos
$data modify storage temp color set value $(color)
$data modify storage temp entity set value "$(show)"
data modify storage temp duration set value 200
execute positioned ~ ~0.6 ~ run function kah:util/trail with storage temp