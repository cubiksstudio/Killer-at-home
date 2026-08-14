summon minecraft:item_display ~ ~ ~ {Tags: ["trap4", "trap"]}
playsound minecraft:block.snow.place master @a ~ ~0.5 ~ 2 1
data remove entity @s Item
kill @s
