function kah:settings/op_check

execute if score voteTime st matches 25:
    data modify storage settings voteTime set value "5     "
    scoreboard players set voteTime st 6

execute if score voteTime st matches 5:
    data modify storage settings voteTime set value "7    "
    scoreboard players set voteTime st 8

execute if score voteTime st matches 7:
    data modify storage settings voteTime set value "10    "
    scoreboard players set voteTime st 11
    
execute if score voteTime st matches 10:
    data modify storage settings voteTime set value "12    "
    scoreboard players set voteTime st 13

execute if score voteTime st matches 12:
    data modify storage settings voteTime set value {text:"15    ",color:yellow}
    scoreboard players set voteTime st 16

execute if score voteTime st matches 15:
    data modify storage settings voteTime set value "20    "
    scoreboard players set voteTime st 21

execute if score voteTime st matches 20:
    data modify storage settings voteTime set value "25    "
    scoreboard players set voteTime st 26


scoreboard players remove voteTime st 1
function kah:settings/game/menu