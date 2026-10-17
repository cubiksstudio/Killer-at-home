scoreboard players reset @s died

if score stage main matches 5:
    unless score infect main matches 1:
        team join died @s
        if score map main matches 1 run tp @s -21.0 -13.0 16.0 180 0
        if score map main matches 2 run tp @s -29.0 -13.0 226.0 180 0

    if score infect main matches 1:
        team join murder
        function kah:gameloop/murder_start