execute at @n[tag=roleShow] as @a[distance=..35] if score *mode vote matches 3 run function kah:util/role_select
#Сброс
scoreboard players set *rand vote 0
scoreboard players set *clas vote 0
scoreboard players set *deth vote 0
scoreboard players set *park vote 0
scoreboard players set *clasic vote 0
scoreboard players set *Infect vote 0
scoreboard players set *double vote 0
scoreboard players set *hide vote 0

#Голоса
execute as @a[scores={map=69}] run scoreboard players add *rand vote 1
execute as @a[scores={map=1}] run scoreboard players add *clas vote 1
execute as @a[scores={map=2}] run scoreboard players add *deth vote 1
execute as @a[scores={map=3}] run scoreboard players add *park vote 1
execute as @a[scores={vote=1}] run scoreboard players add *clasic vote 1
execute as @a[scores={vote=2}] run scoreboard players add *Infect vote 1
execute as @a[scores={vote=3}] run scoreboard players add *double vote 1
execute as @a[scores={vote=4}] run scoreboard players add *hide vote 1

#Текст
data modify entity @n[tag=classCo] text set value [{"score":{"objective":"vote","name":"*clas"}}]
data modify entity @n[tag=dethCo] text set value [{"score":{"objective":"vote","name":"*deth"}}]
data modify entity @n[tag=parkCo] text set value [{"score":{"objective":"vote","name":"*park"}}]
data modify entity @n[tag=randCo] text set value [{"score":{"objective":"vote","name":"*rand"}}]
data modify entity @n[tag=clasMode] text set value [{"score":{"objective":"vote","name":"*clasic"}}]
data modify entity @n[tag=infeMode] text set value [{"score":{"objective":"vote","name":"*Infect"}}]
data modify entity @n[tag=twooMode] text set value [{"score":{"objective":"vote","name":"*double"}}]
data modify entity @n[tag=hideMode] text set value [{"score":{"objective":"vote","name":"*hide"}}]

#fast timre
execute unless entity @a[scores={vote=..0}] if score *vote timer matches 61.. run scoreboard players set *vote timer 60

#Таймер
scoreboard players remove *vote timer 1
scoreboard players operation *tvote timer = *vote timer
scoreboard players add *tvote timer 20
scoreboard players operation *tvote timer /= *20 timer
execute if score *vote timer matches 0.. if score *mode vote matches 1..2 run title @a actionbar {score:{name:"*tvote",objective:"timer"},bold:true}


#итоги
execute if score *vote timer matches 0 run function kah:util/vote0

execute if entity @a[scores={ready=0}] if score *mode vote matches 3 run scoreboard players set *vote timer 101
execute if score *vote timer matches -1 if score *var map matches 2 if score *mode vote matches 3 run function kah:start
execute if score *vote timer matches -1 if score *var map matches 1 if score *mode vote matches 3 run function kah:cutscene/run/c1/run
execute if score *vote timer matches -1 if score *mode vote matches 3 run scoreboard players set *mode vote 0