effect give @s speed 5 2 true
effect give @s resistance 2 10 true
execute on attacker run scoreboard players set @s timer 120
execute on attacker run effect give @s blindness 6 3 true
execute on attacker run effect give @s slowness 6 3 true
scoreboard players set @s block 0