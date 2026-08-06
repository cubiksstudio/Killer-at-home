stopwatch restart vote
scoreboard players set @a vote -1

if score stage main matches 2:
    scoreboard players set vote main 0
    scoreboard players operation voteMax main = vote0 main
    for i in range(7):
        execute if score f"vote{i+1}" main > voteMax main:
            scoreboard players set vote main (i+1)
            scoreboard players operation voteMax main = f"vote{i+1}" main

    scoreboard players operation gamemode main = vote main

    function kah:gameloop/role_select

if score stage main matches 1:
    scoreboard players set vote main 0
    scoreboard players operation voteMax main = vote0 main
    for i in range(7):
        execute if score f"vote{i+1}" main > voteMax main:
            scoreboard players set vote main (i+1)
            scoreboard players operation voteMax main = f"vote{i+1}" main

    scoreboard players operation map main = vote main
    if score map main matches 0 store result score map main run random value 1..4

    scoreboard players set stage main 2
    tp @a 85 -26 -17 90 0

if score stage main matches 0:
    scoreboard players set stage main 1
    tp @a 67 -26 -17 90 0