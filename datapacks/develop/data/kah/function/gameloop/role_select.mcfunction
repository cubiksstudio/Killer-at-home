scoreboard players set stage main 3

as @a[scores={furmur=1..}] run team join murder @s
unless entity @a[scores={furmur=1..}]:
    team join murder @r
    if score gamemode main matches 4 run team join murder @r
