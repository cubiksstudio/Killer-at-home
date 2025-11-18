$data modify entity @n[tag=crutch] text set value $(name)
$summon minecraft:item_frame ~ ~ ~ {Facing:1,Invisible:true,Item:{count:1,id:"minecraft:$(item)",components:{custom_data:{key:$(key)},item_name:"Loading..."},$(extra)},Fixed:true,Tags:["spawning"]}
item modify entity @n[type=item_frame,tag=spawning] container.0 minecraft:name_set
tag @n[type=item_frame,tag=spawning] remove spawning