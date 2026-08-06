$summon minecraft:armor_stand ~ ~-0.9 ~ {Invisible:true,Invulnerable:true,NoBasePlate:true,NoGravity:true,Small:true,equipment:{head:{count:1,id:"minecraft:player_head",components:$(item)}},Tags:[$(tag),"trapB"],Invulnerable:true}
playsound minecraft:block.anvil.break
kill @s