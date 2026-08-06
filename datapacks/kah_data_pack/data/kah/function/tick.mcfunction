execute as @a[team=] run function kah:util/player/reset
effect give @a[team=!kids] minecraft:saturation 10 1 true
execute unless score debug main matches 1 run function kah:tick/nested_execute_0
execute if score stage main matches 1..2 run function kah:tick/nested_execute_1
scoreboard players enable @a settings
execute as @a[scores={settings=1..}] run function kah:settings/trigger
