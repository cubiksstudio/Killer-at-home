setblock -24 -38 35 minecraft:black_concrete
setblock -23 -38 35 minecraft:black_concrete
setblock -22 -38 35 minecraft:black_concrete
setblock -22 -38 36 minecraft:tuff_bricks
setblock -22 -38 37 minecraft:tuff_brick_stairs[facing=north,half=bottom,shape=outer_left]
setblock -22 -38 34 minecraft:tuff_brick_stairs[facing=south,half=bottom]
setblock -25 -38 35 minecraft:tuff_brick_stairs[facing=east,half=top]

setblock -47 -42 19 minecraft:tuff_bricks

setblock -16 -39 -22 minecraft:tuff_brick_stairs[facing=south,half=bottom,shape=outer_left] strict
setblock -17 -39 -21 minecraft:tuff_brick_slab[type=bottom]
setblock -17 -39 -22 minecraft:tuff_brick_slab[type=bottom]
setblock -17 -38 -22 minecraft:tuff_brick_slab[type=top]
setblock -18 -38 -22 minecraft:tuff_bricks
setblock -19 -38 -22 minecraft:dark_oak_planks

#потолок возле кухни
setblock -22 -31 5 air
fill -23 -31 4 -23 -31 3 air
setblock -24 -31 4 minecraft:blackstone_wall
setblock -22 -31 3 minecraft:blackstone_wall
setblock -22 -31 4 minecraft:polished_blackstone_button[face=ceiling]
setblock -21 -31 4 minecraft:blackstone_slab[type=top]
setblock -21 -31 5 minecraft:blackstone_stairs[half=top,facing=east]
setblock -22 -31 6 minecraft:blackstone_slab[type=top]
setblock -23 -31 5 minecraft:blackstone_stairs[half=top,facing=south]

#завал возле кухни
setblock -22 -38 4 minecraft:blackstone
setblock -22 -38 3 minecraft:blackstone
setblock -23 -38 3 minecraft:blackstone
setblock -23 -38 4 minecraft:blackstone_stairs[facing=north]
setblock -22 -38 5 minecraft:blackstone_slab[type=bottom]
setblock -22 -37 3 minecraft:blackstone_stairs[facing=west]
setblock -22 -36 3 minecraft:blackstone_slab[type=bottom]
setblock -23 -37 3 minecraft:blackstone_wall
setblock -21 -38 4 minecraft:blackstone_wall
setblock -22 -37 4 minecraft:polished_blackstone_button[face=floor,facing=west]
setblock -24 -38 5 minecraft:polished_blackstone_button[face=floor]
setblock -21 -38 6 fire

#дверь столовка/сад
setblock -27 -36 26 air
setblock -27 -37 27 air
fill -26 -37 27 -26 -36 27 air
setblock -27 -36 25 minecraft:dark_oak_slab[type=top]
setblock -27 -37 24 minecraft:dark_oak_fence
setblock -27 -38 27 minecraft:dark_oak_stairs[facing=south]
setblock -27 -36 27 minecraft:dark_oak_fence
setblock -28 -38 29 fire[east=true]
setblock -28 -36 28 fire[east=true]
fill -28 -35 26 -28 -35 25 fire[east=true]
setblock -28 -38 25 fire
setblock -25 -38 26 fire
setblock -25 -38 24 fire
setblock -26 -35 26 fire[west=true]
setblock -26 -36 25 fire[north=true]
setblock -27 -38 25 minecraft:dark_oak_slab[type=bottom]
fill -27 -38 26 -27 -37 26 minecraft:dark_oak_fence
fill -27 -37 27 -27 -37 24 minecraft:dark_oak_fence
fill -27 -36 27 -27 -37 27 minecraft:dark_oak_fence
setblock -27 -36 26 minecraft:dark_oak_stairs[half=top,facing=east]

#самый южный коридро
clone -13 28 61 -8 33 56 -13 -39 56
setblock -6 -38 58 fire
setblock -7 -38 60 fire
setblock -7 -35 60 fire

#проход в библиотеке
clone -37 17 60 -35 22 57 -37 -39 57