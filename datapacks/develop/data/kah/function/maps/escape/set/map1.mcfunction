setblock -792 -38 19 minecraft:black_concrete
setblock -791 -38 19 minecraft:black_concrete
setblock -790 -38 19 minecraft:black_concrete
setblock -790 -38 20 minecraft:tuff_bricks
setblock -790 -38 21 minecraft:tuff_brick_stairs[facing=north,half=bottom,shape=outer_left]
setblock -790 -38 18 minecraft:tuff_brick_stairs[facing=south,half=bottom]
setblock -793 -38 19 minecraft:tuff_brick_stairs[facing=east,half=top]

setblock -815 -42 3 minecraft:tuff_bricks

setblock -784 -39 -38 minecraft:tuff_brick_stairs[facing=south,half=bottom,shape=outer_left] strict
setblock -785 -39 -37 minecraft:tuff_brick_slab[type=bottom]
setblock -785 -39 -38 minecraft:tuff_brick_slab[type=bottom]
setblock -785 -38 -38 minecraft:tuff_brick_slab[type=top]
setblock -786 -38 -38 minecraft:tuff_bricks
setblock -787 -38 -38 minecraft:dark_oak_planks

#потолок возле кухни
setblock -790 -31 -11 air
fill -791 -31 -12 -791 -31 -13 air
setblock -792 -31 -12 minecraft:blackstone_wall
setblock -790 -31 -13 minecraft:blackstone_wall
setblock -790 -31 -12 minecraft:polished_blackstone_button[face=ceiling]
setblock -789 -31 -12 minecraft:blackstone_slab[type=top]
setblock -789 -31 -11 minecraft:blackstone_stairs[half=top,facing=east]
setblock -790 -31 -10 minecraft:blackstone_slab[type=top]
setblock -791 -31 -11 minecraft:blackstone_stairs[half=top,facing=south]

#завал возле кухни
setblock -790 -38 -12 minecraft:blackstone
setblock -790 -38 -13 minecraft:blackstone
setblock -791 -38 -13 minecraft:blackstone
setblock -791 -38 -12 minecraft:blackstone_stairs[facing=north]
setblock -790 -38 -11 minecraft:blackstone_slab[type=bottom]
setblock -790 -37 -13 minecraft:blackstone_stairs[facing=west]
setblock -790 -36 -13 minecraft:blackstone_slab[type=bottom]
setblock -791 -37 -13 minecraft:blackstone_wall
setblock -789 -38 -12 minecraft:blackstone_wall
setblock -790 -37 -12 minecraft:polished_blackstone_button[face=floor,facing=west]
setblock -792 -38 -11 minecraft:polished_blackstone_button[face=floor]
setblock -789 -38 -10 fire

#дверь столовка/сад
setblock -795 -36 10 air
setblock -795 -37 11 air
fill -794 -37 11 -794 -36 11 air
setblock -795 -36 9 minecraft:dark_oak_slab[type=top]
setblock -795 -37 8 minecraft:dark_oak_fence
setblock -795 -38 11 minecraft:dark_oak_stairs[facing=south]
setblock -795 -36 11 minecraft:dark_oak_fence
setblock -796 -38 13 fire[east=true]
setblock -796 -36 12 fire[east=true]
fill -796 -35 10 -796 -35 9 fire[east=true]
setblock -796 -38 9 fire
setblock -793 -38 10 fire
setblock -793 -38 8 fire
setblock -794 -35 10 fire[west=true]
setblock -794 -36 9 fire[north=true]
setblock -795 -38 9 minecraft:dark_oak_slab[type=bottom]
fill -795 -38 10 -795 -37 10 minecraft:dark_oak_fence
fill -795 -37 11 -795 -37 8 minecraft:dark_oak_fence
fill -795 -36 11 -795 -37 11 minecraft:dark_oak_fence
setblock -795 -36 10 minecraft:dark_oak_stairs[half=top,facing=east]

#самый южный коридор
clone -781 28 45 -24 33 40 -781 -39 40
setblock -774 -38 42 fire
setblock -775 -38 44 fire
setblock -775 -35 44 fire

#проход в библиотеке
clone -805 17 44 -803 22 41 -805 -39 41