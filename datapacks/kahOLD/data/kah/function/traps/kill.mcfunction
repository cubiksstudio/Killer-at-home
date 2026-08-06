execute at @s run playsound minecraft:block.copper_trapdoor.open
execute at @s run kill @e[type=minecraft:item,distance=..1.5,nbt={OnGround:1b,Item:{components:{"minecraft:custom_data":{trash:1}}}}]
kill @s