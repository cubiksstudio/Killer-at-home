effect give @s speed 5 2 true
effect give @s resistance 2 10 true
particle minecraft:glow ~ ~1 ~ 0.3 0.3 0.3 1 80
execute on attacker run function kah:util/attack_block/nested_execute_0
scoreboard players set @s block 0
