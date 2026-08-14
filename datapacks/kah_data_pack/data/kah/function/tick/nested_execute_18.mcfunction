execute if entity @s[tag=trap1] as @a[distance=..0.4, team=kids] run function kah:items/traps/trap1
execute if entity @s[tag=trap5] as @a[distance=..0.3, team=kids] run function kah:items/traps/trap5
execute if entity @s[tag=trap4] as @a[distance=..1.2, team=kids] run function kah:items/traps/trap4
execute if entity @s[tag=trap4] run particle dust{color: [0.73d, 0.05d, 0.25d], scale: 0.6d} ~ ~ ~ 0.2 0.2 0.2 0 3 force @a[team=murder]
execute if entity @s[tag=tpB] run particle dust{color: [0.08d, 0.17d, 0.82d], scale: 0.8d} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder, scores={mrole=3..4}]
execute if entity @s[tag=tpR] run particle dust{color: [0.84d, 0.14d, 0.14d], scale: 0.8d} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder, scores={mrole=3..4}]
execute if entity @s[tag=tpY] run particle dust{color: [0.98d, 1.0d, 0.16d], scale: 0.8d} ~ ~1.5 ~ 0.6 1 0.6 1 5 force @a[team=murder, scores={mrole=3..4}]
