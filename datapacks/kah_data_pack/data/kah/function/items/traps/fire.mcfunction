summon marker ~ ~ ~ {Tags: ["newfire", "trap"]}
execute as @e[tag=newfire, type=marker] at @s positioned as @p[team=murder] rotated as @p[team=murder] run tp @s ~ ~1.43 ~ ~ ~
tag @e[tag=newfire] add fire
tag @e[tag=newfire] remove newfire
kill @e[type=item, nbt={Item: {count: 1, components: {"minecraft:custom_data": {fire: 1}}}}]
