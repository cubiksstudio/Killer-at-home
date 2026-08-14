summon minecraft:marker ~ ~1.5 ~ {Tags: ["smoke", "trap"]}
playsound minecraft:block.snow.place master @a ~ ~2 ~ 2 1
data remove entity @s Item
kill @s
