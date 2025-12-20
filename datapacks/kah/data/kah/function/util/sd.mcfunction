function flt:fruit/fruit_tick
function flt:interact

scoreboard players remove @a[scores={interact_cooldown=1..}] interact_cooldown 1
scoreboard players remove @a[scores={item_cooldown=1..}] item_cooldown 1
scoreboard players add @a item_cooldown 0

tellraw @a[scores={item_cooldown=1}] {"text":"[ перезарядка закончена ]",bold:true,color:green}

execute as @a[scores={fruit=1}] run attribute @s minecraft:max_health modifier add fruit 1 add_value
execute as @a[scores={fruit=2}] run attribute @s minecraft:max_health modifier add fruit 2 add_value
execute as @a[scores={fruit=3}] run attribute @s minecraft:max_health modifier add fruit 3 add_value
execute as @a[scores={fruit=4}] run attribute @s minecraft:max_health modifier add fruit 4 add_value
execute as @a[scores={fruit=5}] run attribute @s minecraft:max_health modifier add fruit 5 add_value
execute as @a[scores={fruit=6}] run attribute @s minecraft:max_health modifier add fruit 6 add_value
execute as @a[scores={fruit=7}] run attribute @s minecraft:max_health modifier add fruit 7 add_value
execute as @a[scores={fruit=8}] run attribute @s minecraft:max_health modifier add fruit 8 add_value
execute as @a[scores={fruit=9}] run attribute @s minecraft:max_health modifier add fruit 9 add_value
execute as @a[scores={fruit=10}] run attribute @s minecraft:max_health modifier add fruit 10 add_value
execute as @a[scores={fruit=11}] run attribute @s minecraft:max_health modifier add fruit 11 add_value
execute as @a[scores={fruit=12}] run attribute @s minecraft:max_health modifier add fruit 12 add_value
execute as @a[scores={fruit=13}] run attribute @s minecraft:max_health modifier add fruit 13 add_value
execute as @a[scores={fruit=14}] run attribute @s minecraft:max_health modifier add fruit 14 add_value
execute as @a[scores={fruit=15}] run attribute @s minecraft:max_health modifier add fruit 15 add_value
execute as @a[scores={fruit=16}] run attribute @s minecraft:max_health modifier add fruit 16 add_value
execute as @a[scores={fruit=17}] run attribute @s minecraft:max_health modifier add fruit 17 add_value
execute as @a[scores={fruit=18}] run attribute @s minecraft:max_health modifier add fruit 18 add_value
execute as @a[scores={fruit=19}] run attribute @s minecraft:max_health modifier add fruit 19 add_value
execute as @a[scores={fruit=20}] run attribute @s minecraft:max_health modifier add fruit 20 add_value

execute as @a[scores={nails=1}] run attribute @s minecraft:max_health modifier add nails -2 add_value
execute as @a[scores={nails=2}] run attribute @s minecraft:max_health modifier add nails -4 add_value
execute as @a[scores={nails=3}] run attribute @s minecraft:max_health modifier add nails -6 add_value
execute as @a[scores={nails=4}] run attribute @s minecraft:max_health modifier add nails -8 add_value
execute as @a[scores={nails=5}] run attribute @s minecraft:max_health modifier add nails -10 add_value

execute as @a[scores={nails=1}] run attribute @s minecraft:attack_damage modifier add fruit 0.025 add_multiplied_base
execute as @a[scores={nails=2}] run attribute @s minecraft:attack_damage modifier add fruit 0.05 add_multiplied_base
execute as @a[scores={nails=3}] run attribute @s minecraft:attack_damage modifier add fruit 0.075 add_multiplied_base
execute as @a[scores={nails=4}] run attribute @s minecraft:attack_damage modifier add fruit 0.1 add_multiplied_base
execute as @a[scores={nails=5}] run attribute @s minecraft:attack_damage modifier add fruit 0.125 add_multiplied_base

execute as @a[scores={curse=0}] run attribute @s minecraft:max_health base set 20
execute as @a[scores={curse=0}] run attribute @s minecraft:burning_time base set 1
execute as @a[scores={curse=0}] run attribute @s minecraft:fall_damage_multiplier base set 1
execute as @a[scores={curse=0}] run attribute @s minecraft:sneaking_speed base set 0.3
execute as @a[scores={curse=0}] run attribute @s minecraft:block_break_speed base set 1

execute as @a[scores={curse=1}] run title @s actionbar {"text":"☠","color":"aqua"}
execute as @a[scores={curse=1}] run attribute @s minecraft:max_health base set 19
execute as @a[scores={curse=1}] run attribute @s minecraft:burning_time base set 1.2
execute as @a[scores={curse=1}] run attribute @s minecraft:fall_damage_multiplier base set 1.1
execute as @a[scores={curse=1}] run attribute @s minecraft:sneaking_speed base set 0.25
execute as @a[scores={curse=1}] run attribute @s minecraft:block_break_speed base set 0.9
execute at @a[scores={curse=1}] run particle dust{color:[0.0,1.0,1.0],scale:0.3} ~ ~1 ~ 0.5 1 0.5 1 1 normal

execute as @a[scores={curse=2}] run title @s actionbar {"text":"☠☠","color":"dark_aqua"}
execute as @a[scores={curse=2}] run attribute @s minecraft:max_health base set 17
execute as @a[scores={curse=2}] run attribute @s minecraft:burning_time base set 1.5
execute as @a[scores={curse=2}] run attribute @s minecraft:fall_damage_multiplier base set 1.5
execute as @a[scores={curse=2}] run attribute @s minecraft:sneaking_speed base set 0.2
execute as @a[scores={curse=2}] run attribute @s minecraft:block_break_speed base set 0.85
execute at @a[scores={curse=2}] run particle dust{color:[0.0,0.5,0.5],scale:0.5} ~ ~1 ~ 0.5 1 0.5 1 1 normal

execute as @a[scores={curse=3}] run title @s actionbar {"text":"☠☠☠","color":"red"}
execute as @a[scores={curse=3}] run attribute @s minecraft:max_health base set 15
execute as @a[scores={curse=3}] run attribute @s minecraft:burning_time base set 2
execute as @a[scores={curse=3}] run attribute @s minecraft:fall_damage_multiplier base set 2
execute as @a[scores={curse=3}] run attribute @s minecraft:sneaking_speed base set 0.15
execute as @a[scores={curse=3}] run attribute @s minecraft:block_break_speed base set 0.75
execute at @a[scores={curse=3}] run particle dust{color:[1.0,0.16,0.16],scale:0.8} ~ ~1 ~ 0.5 1 0.5 1 1 normal

execute as @a[scores={curse=4}] run title @s actionbar {"text":"☠☠☠☠","color":"dark_red"}
execute as @a[scores={curse=4}] run attribute @s minecraft:max_health base set 10
execute as @a[scores={curse=4}] run attribute @s minecraft:burning_time base set 3
execute as @a[scores={curse=4}] run attribute @s minecraft:fall_damage_multiplier base set 4
execute as @a[scores={curse=4}] run attribute @s minecraft:sneaking_speed base set 0.1
execute as @a[scores={curse=4}] run attribute @s minecraft:block_break_speed base set 0.6
execute at @a[scores={curse=4}] run particle dust{color:[0.64,0.1,0.1],scale:1} ~ ~1 ~ 0.5 1 0.5 1 1 normal

execute as @a[scores={curse=5}] run title @s actionbar {"text":"☠☠☠☠☠","color":"dark_purple"}
execute as @a[scores={curse=5}] run attribute @s minecraft:max_health base set 2
execute as @a[scores={curse=5}] run attribute @s minecraft:burning_time base set 10000
execute as @a[scores={curse=5}] run attribute @s minecraft:fall_damage_multiplier base set 10
execute as @a[scores={curse=5}] run attribute @s minecraft:sneaking_speed base set 0.01
execute as @a[scores={curse=5}] run attribute @s minecraft:block_break_speed base set 0.4
execute at @a[scores={curse=5}] run particle dust{color:[0.6,0.0,1.0],scale:1.2} ~ ~1 ~ 0.5 1 0.5 1 1 normal

execute as @a[scores={curse=6}] run title @s actionbar {"text":"☠☠☠☠☠☠","color":"black"}
execute as @a[scores={curse=6}] run attribute @s minecraft:max_health base set 1
execute as @a[scores={curse=6}] run attribute @s minecraft:burning_time base set 1000000
execute as @a[scores={curse=6}] run attribute @s minecraft:fall_damage_multiplier base set 100
execute as @a[scores={curse=6}] run attribute @s minecraft:sneaking_speed base set 0.001
execute as @a[scores={curse=6}] run attribute @s minecraft:block_break_speed base set 0.1
execute as @a[scores={curse=6}] run attribute @s minecraft:attack_speed base set 0.8
execute as @a[scores={curse=6}] run attribute @s minecraft:attack_damage base set 0.2
execute as @a[scores={curse=6}] run attribute @s minecraft:step_height base set 0
execute as @a[scores={curse=6}] run attribute @s minecraft:safe_fall_distance base set 0
execute as @a[scores={curse=6}] run attribute @s minecraft:jump_strength base set 0.3
execute at @a[scores={curse=6}] run particle dust{color:[0.0,0.0,0.0],scale:1.4} ~ ~1 ~ 0.5 1 0.5 1 1 normal