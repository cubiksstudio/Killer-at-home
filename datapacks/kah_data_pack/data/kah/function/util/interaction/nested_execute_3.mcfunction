execute if entity @s[tag=Start] on target run function kah:util/interaction/nested_execute_1
execute if entity @s[tag=vote0] on target run scoreboard players set @s vote 0
execute if entity @s[tag=vote1] on target run scoreboard players set @s vote 1
execute if entity @s[tag=vote2] on target run scoreboard players set @s vote 2
execute if entity @s[tag=vote3] on target run scoreboard players set @s vote 3
execute if entity @s[tag=vote4] on target run scoreboard players set @s vote 4
execute if entity @s[tag=vote5] on target run scoreboard players set @s vote 5
execute if entity @s[tag=vote6] on target run scoreboard players set @s vote 6
execute if entity @s[tag=vote7] on target run scoreboard players set @s vote 7
execute if entity @s[tag=elDown] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/down
execute if entity @s[tag=elUp] on target unless entity @s[team=murder] as @n[tag=elevator] run function kah:util/elevator/up
execute if entity @s[tag=door] at @s if data entity @s interaction run function kah:doors/interect/use with entity @s data
execute if entity @s[tag=doorLock] on target run function kah:util/interaction/nested_execute_2
execute if entity @s[tag=settings] on target run function kah:settings/main
execute if entity @s[tag=itemInteraction] if data entity @s interaction run function kah:items/pick_up
execute if entity @s[tag=discord] on target run tellraw @a {storage: "lang", nbt: "clickDiscord", interpret: true, color: "green", click_event: {action: "open_url", url: "https://discord.gg/mw8WG4vwGb"}}
data remove entity @s interaction
