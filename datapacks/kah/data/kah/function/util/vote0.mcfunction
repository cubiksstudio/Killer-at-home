
execute if score *mode vote matches 2 run scoreboard players operation *max vote = *clasic vote
execute if score *mode vote matches 2 if score *Infect vote > *max vote run scoreboard players set *var vote 2
execute if score *mode vote matches 2 if score *Infect vote > *max vote run scoreboard players operation *max vote = *Infect vote
execute if score *mode vote matches 2 if score *double vote > *max vote run scoreboard players set *var vote 3
execute if score *mode vote matches 2 if score *double vote > *max vote run scoreboard players operation *max vote = *double vote
execute if score *mode vote matches 2 if score *hide vote > *max vote run scoreboard players set *var vote 4
execute if score *mode vote matches 2 if score *hide vote > *max vote run scoreboard players operation *max vote = *hide vote
execute if score *mode vote matches 2 run function kah:util/game/after_vote

execute if score *mode vote matches 2 run scoreboard players set *vote timer 101
execute if score *mode vote matches 2 run scoreboard players set *mode vote 3






execute if score *mode vote matches 1 run scoreboard players operation *max vote = *rand vote
execute if score *mode vote matches 1 if score *clas vote > *max vote run scoreboard players set *var map 1
execute if score *mode vote matches 1 if score *clas vote > *max vote run scoreboard players operation *max vote = *clas vote
execute if score *mode vote matches 1 if score *deth vote > *max vote run scoreboard players set *var map 2
execute if score *mode vote matches 1 if score *deth vote > *max vote run scoreboard players operation *max vote = *deth vote
execute if score *mode vote matches 1 if score *park vote > *max vote run scoreboard players set *var map 3
execute if score *mode vote matches 1 if score *park vote > *max vote run scoreboard players operation *max vote = *park vote

execute if score *var map matches 69 store result score *var map run random value 1..3
execute if score *mode vote matches 1 run tp @a 85.5 -26 -16.5 90 0
execute if score *mode vote matches 1 run scoreboard players set *vote timer 201
execute if score *mode vote matches 1 run scoreboard players set *mode vote 2