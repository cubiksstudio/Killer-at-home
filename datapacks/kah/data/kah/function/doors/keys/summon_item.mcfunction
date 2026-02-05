$data modify entity 66f57f08-f38c-4c6c-a6a0-cddbc4ea8540 text set value [{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key$(key)",interpret:true}]
$summon minecraft:item_frame $(x) $(y) $(z) {Facing:1,Invisible:true,Item:{count:1,id:"$(item)",components:{custom_data:{key:$(key),team:1},item_name:"Loading...",$(extra)}},Fixed:true,Tags:["spawning"]}
execute as @p run item modify entity @n[type=item_frame,tag=spawning] contents minecraft:name_set
execute store result storage temp rot int 1 run random value 0..214748364
execute as @n[type=item_frame,tag=spawning] run function kah:doors/keys/rotate with storage temp
tag @n[type=item_frame,tag=spawning] remove spawning