execute as @a[scores={op_mode=1..}] if score *var lang matches 1 run dialog show @s kah:settings/operator_mode_ru
execute as @a[scores={op_mode=1..}] if score *var lang matches 2 run dialog show @s kah:settings/operator_mode_en
scoreboard players reset @a op_mode
scoreboard players enable @a op_mode

execute as @a[scores={furmur_dil=1..}] if score *var lang matches 1 run dialog show @s kah:settings/furmur_ru
execute as @a[scores={furmur_dil=1..}] if score *var lang matches 2 run dialog show @s kah:settings/furmur_en
scoreboard players reset @a furmur_dil
scoreboard players enable @a furmur_dil