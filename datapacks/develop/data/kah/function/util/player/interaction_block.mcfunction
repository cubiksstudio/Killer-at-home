unless score debug main matches 0 run attribute @s minecraft:block_interaction_range base set 4.5
unless score debug main matches 0 run return fail

if entity @s[distance=4.5..] run attribute @s minecraft:block_interaction_range base set -1
if entity @s[distance=4.5..] run return fail

unless block ~ ~ ~ air unless block ~ ~ ~ #minecraft:doors run attribute @s minecraft:block_interaction_range base set -1
unless block ~ ~ ~ air unless block ~ ~ ~ #minecraft:doors run return fail


if block ~ ~ ~ #minecraft:doors run attribute @s minecraft:block_interaction_range base set 4.5
if block ~ ~ ~ #minecraft:doors run return fail


execute positioned ^ ^ ^1 run function kah:util/player/interaction_block