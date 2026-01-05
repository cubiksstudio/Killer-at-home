$execute store result score *temp air run random value 1..$(id)
scoreboard players operation *temp air -= *1 air
return run scoreboard players get *temp air