effect give @s speed 5 2 true
effect give @s resistance 2 10 true
particle minecraft:glow ~ ~1 ~ 0.3 0.3 0.3 1 80


execute on attacker:
    effect give @s blindness 6 3 true
    effect give @s slowness 6 3 true
    attribute @s attack_knockback base set 0
    effect give @s minecraft:unluck 6 0 true

scoreboard players set @s block 0