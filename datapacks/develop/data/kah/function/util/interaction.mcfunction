advancement revoke @s only kah:interaction

as @e[distance=..10,type=minecraft:interaction]:
    if entity @s[tag=Start] on target:
        if score stage main matches 1 run tp @a 67 -26 -17 90 0
        if score stage main matches 2 run tp @a 85 -26 -17 90 0
        if score stage main matches 3:
            team join kids @s
            tp @s 74.0 -26 -48 180 0
        if score stage main matches 4.. run team join died @s
        if score stage main matches 0 if score start st matches 1 run function kah:gameloop/start_vote
        if score stage main matches 0 if score start st matches 0 run tellraw @s {storage:"lang",nbt:"startOff",interpret:true,color:red}

    if entity @s[tag=vote0] on target run scoreboard players set @s vote 0
    if entity @s[tag=vote1] on target run scoreboard players set @s vote 1
    if entity @s[tag=vote2] on target run scoreboard players set @s vote 2
    if entity @s[tag=vote3] on target run scoreboard players set @s vote 3
    if entity @s[tag=vote4] on target run scoreboard players set @s vote 4
    if entity @s[tag=vote5] on target run scoreboard players set @s vote 5
    if entity @s[tag=vote6] on target run scoreboard players set @s vote 6
    if entity @s[tag=vote7] on target run scoreboard players set @s vote 7

    if entity @s[tag=elDown] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/down
    if entity @s[tag=elUp] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/up
    
    if entity @s[tag=door] at @s if data entity @s interaction run function kah:doors/interect/use with entity @s data

    if entity @s[tag=doorLock] on target:
        title @s subtitle "Дверь не открываеться!"
        title @s title " "

    if entity @s[tag=settings] on target run function kah:settings/main

    if entity @s[tag=itemInteraction] if data entity @s interaction run function kah:items/pick_up
    
    if entity @s[tag=discord] on target run tellraw @a {storage:"lang",nbt:"clickDiscord",interpret:true,color:green,click_event:{action:"open_url",url:"https://discord.gg/mw8WG4vwGb"}}

    data remove entity @s interaction