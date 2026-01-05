$data modify storage temp pos1 set value $(pos1)
$data modify storage temp pos2 set value $(pos2)
execute store result score x1 math run data get storage temp pos1[0]
execute store result score y1 math run data get storage temp pos1[1]
execute store result score z1 math run data get storage temp pos1[2]
execute store result score x2 math run data get storage temp pos2[0]
execute store result score y2 math run data get storage temp pos2[1]
execute store result score z2 math run data get storage temp pos2[2]

scoreboard players operation x1 math -= x2 math
scoreboard players operation y1 math -= y2 math
scoreboard players operation z1 math -= z2 math

scoreboard players operation x1 math *= x1 math
scoreboard players operation y1 math *= y1 math
scoreboard players operation z1 math *= z1 math

scoreboard players operation x1 math += y1 math
scoreboard players operation x1 math += z1 math

scoreboard players operation in math = x1 math
function kah:util/math/sqrt
return run scoreboard players get out math