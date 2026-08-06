execute if items entity @s container.* minecraft:player_head[minecraft:custom_data={Trap:1}] run function kah:traps/trap1
execute if items entity @s container.* minecraft:player_head[minecraft:custom_data={Trap:5}] run function kah:traps/trap5
execute as @e[tag=Trap] unless items entity @s armor.head minecraft:player_head run kill @s
execute as @e[tag=trap5] unless items entity @s armor.head minecraft:player_head run kill @s