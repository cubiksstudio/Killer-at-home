execute store result score rand main run random value 1..3
execute if score rand main matches 1 run data modify storage minecraft:temp c set value "B"
execute if score rand main matches 2 run data modify storage minecraft:temp c set value "R"
execute if score rand main matches 3 run data modify storage minecraft:temp c set value "Y"
