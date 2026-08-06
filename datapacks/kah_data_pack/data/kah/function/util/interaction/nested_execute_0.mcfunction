execute if score stage main matches 5 run team join died @s
execute if score stage main matches 0 if score start st matches 1 run function kah:gameloop/start_vote
execute if score stage main matches 0 if score start st matches 0 run tellraw @s {storage: "lang", nbt: "startOff", interpret: true, color: "red"}
