execute if score *smoke timer matches 0 run particle minecraft:dust{color:[0.87,0.87,0.87],scale:0.6} ~ ~ ~ 0.6 0.8 0.6 0 1 force @a[team=kids]
execute run particle minecraft:dust{color:[0.87,0.87,0.87],scale:0.6} ~ ~ ~ 0.6 0.8 0.6 0 1 force @a[team=murder]
effect give @a[team=murder,scores={mrole=2},distance=..2.2] invisibility 1 1 true