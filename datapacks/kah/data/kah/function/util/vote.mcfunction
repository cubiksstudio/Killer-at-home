execute as @e[tag=mapri] on target run scoreboard players set @s map 69
execute as @e[tag=map1i] on target run scoreboard players set @s map 1
execute as @e[tag=map2i] on target run scoreboard players set @s map 2
execute as @e[tag=map3i] on target run scoreboard players set @s map 3

execute as @e[tag=mapri] run data remove entity @s interaction
execute as @e[tag=map1i] run data remove entity @s interaction
execute as @e[tag=map2i] run data remove entity @s interaction
execute as @e[tag=map3i] run data remove entity @s interaction


scoreboard players set *rand vote 0
scoreboard players set *clas vote 0
scoreboard players set *deth vote 0
scoreboard players set *park vote 0

execute as @a[scores={map=69}] run scoreboard players add *rand vote 1
execute as @a[scores={map=1}] run scoreboard players add *clas vote 1
execute as @a[scores={map=2}] run scoreboard players add *deth vote 1
execute as @a[scores={map=3}] run scoreboard players add *park vote 1



data modify entity @n[tag=classCo] text set value [{"score":{"objective":"vote","name":"*clas"}}]
data modify entity @n[tag=dethCo] text set value [{"score":{"objective":"vote","name":"*deth"}}]
data modify entity @n[tag=parkCo] text set value [{"score":{"objective":"vote","name":"*park"}}]
data modify entity @n[tag=randCo] text set value [{"score":{"objective":"vote","name":"*rand"}}]

execute unless entity @a[scores={map=..0}] if score *vote timer matches 61.. if score *mode vote matches 1 run scoreboard players set *vote timer 60

scoreboard players remove *vote timer 1
scoreboard players operation *tvote timer = *vote timer
scoreboard players add *tvote timer 20
scoreboard players operation *tvote timer /= *20 timer
execute if score *vote timer matches 0.. if score *mode vote matches 1..2 run title @a actionbar {score:{name:"*tvote",objective:"timer"},bold:true}

execute if score *vote timer matches 0 if score *mode vote matches 1 run scoreboard players set *max vote -1
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *rand vote > *max vote run scoreboard players set *var map 69
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *rand vote > *max vote run scoreboard players operation *max vote = *rand vote
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *clas vote > *max vote run scoreboard players set *var map 1
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *clas vote > *max vote run scoreboard players operation *max vote = *clas vote
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *deth vote > *max vote run scoreboard players set *var map 2
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *deth vote > *max vote run scoreboard players operation *max vote = *deth vote
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *park vote > *max vote run scoreboard players set *var map 3
execute if score *vote timer matches 0 if score *mode vote matches 1 if score *park vote > *max vote run scoreboard players operation *max vote = *park vote

execute if score *var map matches 69 store result score *var map run random value 1..3
execute if score *vote timer matches 0 if score *mode vote matches 1 unless entity @s[scores={op=1}] run tp @a 85.5 -26 -16.5 90 0
execute if score *vote timer matches 0 if score *mode vote matches 1 if entity @s[scores={op=1}] run tp @a[scores={op=1}] 85.5 -26 -16.5 90 0
execute if score *vote timer matches 0 if score *mode vote matches 1 run scoreboard players set *vote timer 201
execute if score *vote timer matches 201 if score *mode vote matches 1 run scoreboard players set *mode vote 2






execute as @e[tag=clasic] on target run scoreboard players set @s vote 1
execute as @e[tag=Infect] on target run scoreboard players set @s vote 2
execute as @e[tag=double] on target run scoreboard players set @s vote 3
execute as @e[tag=hide] on target run scoreboard players set @s vote 4

execute as @e[tag=clasic] run data remove entity @s interaction
execute as @e[tag=Infect] run data remove entity @s interaction
execute as @e[tag=double] run data remove entity @s interaction
execute as @e[tag=hide] run data remove entity @s interaction


scoreboard players set *clasic vote 0
scoreboard players set *Infect vote 0
scoreboard players set *double vote 0
scoreboard players set *hide vote 0

execute as @a[scores={vote=1}] run scoreboard players add *clasic vote 1
execute as @a[scores={vote=2}] run scoreboard players add *Infect vote 1
execute as @a[scores={vote=3}] run scoreboard players add *double vote 1
execute as @a[scores={vote=4}] run scoreboard players add *hide vote 1

execute unless entity @a[scores={vote=..0}] if score *vote timer matches 61.. if score *mode vote matches 2 run scoreboard players set *vote timer 60

data modify entity @n[tag=clasMode] text set value [{"score":{"objective":"vote","name":"*clasic"}}]
data modify entity @n[tag=infeMode] text set value [{"score":{"objective":"vote","name":"*Infect"}}]
data modify entity @n[tag=twooMode] text set value [{"score":{"objective":"vote","name":"*double"}}]
data modify entity @n[tag=hideMode] text set value [{"score":{"objective":"vote","name":"*hide"}}]

execute if score *vote timer matches 0 if score *mode vote matches 2 run function kah:util/game/after_vote
execute if score *vote timer matches 0 if score *mode vote matches 2 run scoreboard players set *max vote -1
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *clasic vote > *max vote run scoreboard players set *var vote 1
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *clasic vote > *max vote run scoreboard players operation *max vote = *clasic vote
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *Infect vote > *max vote run scoreboard players set *var vote 2
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *Infect vote > *max vote run scoreboard players operation *max vote = *Infect vote
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *double vote > *max vote run scoreboard players set *var vote 3
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *double vote > *max vote run scoreboard players operation *max vote = *double vote
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *hide vote > *max vote run scoreboard players set *var vote 4
execute if score *vote timer matches 0 if score *mode vote matches 2 if score *hide vote > *max vote run scoreboard players operation *max vote = *hide vote
execute if score *vote timer matches 0 if score *mode vote matches 2 run scoreboard players set *vote timer 101
execute if score *vote timer matches 101 if score *mode vote matches 2 run scoreboard players set *mode vote 3

execute if entity @a[scores={ready=0}] if score *mode vote matches 3 run scoreboard players set *vote timer 101

execute if score *vote timer matches -1 if score *var map matches 2 if score *mode vote matches 3 run function kah:start
execute if score *vote timer matches -1 if score *var map matches 1 if score *mode vote matches 3 run function kah:cutscene/run/c1/run
execute if score *vote timer matches -1 if score *mode vote matches 3 run scoreboard players set *mode vote 0

execute at @n[tag=roleShow] as @a[distance=..35] if score *mode vote matches 3 run function kah:util/role_select