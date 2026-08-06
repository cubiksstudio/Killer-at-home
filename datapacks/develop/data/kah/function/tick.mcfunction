
#----------
# Игроки
#----------
as @a[team=] run function kah:util/player/reset
effect give @a[team=!kids] minecraft:saturation 10 1 true

unless score debug main matches 1:
    gamemode adventure @a[team=!died]
    gamemode spectator @a[team=died]


#----------
# GameLoop
#----------

#vote
if score stage main matches 1..2:
    for i in range(8):
        scoreboard players set f"vote{(i)}" main 0
        as @a[scores={vote=i}] run scoreboard players add f"vote{(i)}" main 1
        as @e[type=text_display,tag=f"vote{(i)}"] run data modify entity @s text set value {score:{name:f"vote{(i)}",objective:"main"}}
    execute store result score temp main run stopwatch query minecraft:vote
    scoreboard players operation time main = voteTime st
    scoreboard players operation time main -= temp main
    title @a actionbar {score:{name:"time",objective:"main"},bold:true}
    if score temp main = voteTime st run function kah:gameloop/start_vote


#----------
# Другое
#----------
scoreboard players enable @a settings
execute as @a[scores={settings=1..}] run function kah:settings/trigger