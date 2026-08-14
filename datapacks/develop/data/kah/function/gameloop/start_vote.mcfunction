stopwatch restart vote
scoreboard players set @a vote -1

#end vote
if score stage main matches 2:
    scoreboard players set vote main 0
    scoreboard players operation voteMax main = vote0 main
    for i in range(7):
        execute if score f"vote{i+1}" main > voteMax main:
            scoreboard players set vote main (i+1)
            scoreboard players operation voteMax main = f"vote{i+1}" main

    scoreboard players operation gamemode main = vote main

    function kah:gameloop/role_select_start
    effect clear @a minecraft:invisibility 
    as @e[type=minecraft:text_display,tag=gamemodeVote] run data modify entity @s[type=minecraft:text_display] see_through set value false


#gamemode vote
if score stage main matches 1:
    scoreboard players set vote main 0
    scoreboard players operation voteMax main = vote0 main
    for i in range(7):
        execute if score f"vote{i+1}" main > voteMax main:
            scoreboard players set vote main (i+1)
            scoreboard players operation voteMax main = f"vote{i+1}" main

    scoreboard players operation map main = vote main
    if score map main matches 0 store result score map main run random value 1..4
    
    as @e[type=minecraft:text_display,tag=mapVote] run data modify entity @s[type=minecraft:text_display] see_through set value false
    as @e[type=minecraft:text_display,tag=gamemodeVote] run data modify entity @s[type=minecraft:text_display] see_through set value true

    scoreboard players set stage main 2
    tp @a 85 -26 -17 90 0

    if score map main matches 1 run forceload add 22 57 -52 -25
    if score map main matches 2 run forceload add -15 201 -44 172
    if score map main matches 3 run forceload add 5 -106 -137 -250


#map vote
if score stage main matches 0:
    effect give @a minecraft:invisibility infinite 1 true
    as @e[type=minecraft:text_display,tag=mapVote] run data modify entity @s[type=minecraft:text_display] see_through set value true
    forceload remove all
    scoreboard players set stage main 1
    tp @a 67 -26 -17 90 0