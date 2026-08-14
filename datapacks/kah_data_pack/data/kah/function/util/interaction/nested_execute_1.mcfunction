execute if score stage main matches 1 run tp @a 67 -26 -17 90 0
execute if score stage main matches 2 run tp @a 85 -26 -17 90 0
execute if score stage main matches 3 run function kah:util/interaction/nested_execute_0
execute if score stage main matches 4.. run team join died @s
execute if score stage main matches 0 if score start st matches 1 run function kah:gameloop/start_vote
execute if score stage main matches 0 if score start st matches 0 run tellraw @s {storage: "lang", nbt: "startOff", interpret: true, color: "red"}
