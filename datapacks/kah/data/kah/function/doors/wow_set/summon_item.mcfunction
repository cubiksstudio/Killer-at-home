$data modify entity 66f57f08-f38c-4c6c-a6a0-cddbc4ea8540 text set value $(name)
$summon minecraft:item_frame ~ ~ ~ {Facing:1,Invisible:true,Item:{count:1,id:"minecraft:$(item)",components:{custom_data:{key:$(key)},item_name:"Loading..."},$(extra)},Fixed:true,Tags:["spawning"]}
execute as @p run item modify entity @n[type=item_frame,tag=spawning] contents minecraft:name_set
tag @n[type=item_frame,tag=spawning] remove spawning