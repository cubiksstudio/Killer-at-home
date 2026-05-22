$function kah:doors/keys/summon {map:$(map),key:1,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key1",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:2,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key2",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:3,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key3",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:4,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key4",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:5,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key5",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:6,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key6",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:7,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key7",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:8,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key8",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:9,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key9",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:10,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key10",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:11,item:"ominous_trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key11",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:12,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key12",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:13,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key13",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:14,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key14",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:15,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key15",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:16,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key16",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:17,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key17",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:18,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key18",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:19,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key19",interpret:true}]}
$function kah:doors/keys/summon {map:$(map),key:20,item:"trial_key",extra:"",name:[{storage:"lang",nbt:"keyFrom",interpret:true},{storage:"lang",nbt:"key20",interpret:true}]}

function kah:util/balance {def:4,plr:2,rand:6}
$execute if score *items help matches 1 as @e[type=marker,tag=balance] run function kah:doors/keys/summon {map:$(map),key:"h",item:"minecraft:sweet_berries",extra:'max_stack_size:1,food:{nutrition:0,saturation:0,can_always_eat:true},consumable:{on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:1,id:"minecraft:instant_health",show_icon:true,show_particles:true}]}],consume_seconds:0.3}'}
function kah:util/balance {def:3,plr:1,rand:3}
$execute if score *items help matches 1 as @e[type=marker,tag=balance] run function kah:doors/keys/summon {map:$(map),key:"s",item:"minecraft:glow_berries",extra:'max_stack_size:1,food:{nutrition:0,saturation:0,can_always_eat:true},consumable:{on_consume_effects:[{type:apply_effects,effects:[{amplifier:2,duration:80,id:"minecraft:speed",show_icon:true,show_particles:true}]}],consume_seconds:0.6}'}
$execute if score *items help matches 1 at @e[limit=6,sort=random,tag=m$(map)keyc] run function kah:doors/wow_set/summon_item {key:0,name:[{storage:"lang",nbt:"item5",interpret:true}],item:"minecraft:cookie",extra:{max_stack_size:1,food:{nutrition:0,saturation:0,can_always_eat:true},consumable:{on_consume_effects:[{type:apply_effects,effects:[{amplifier:1,duration:140,id:"minecraft:invisibility",show_icon:true,show_particles:true}]}],consume_seconds:1.2}}}
$execute if score *items help matches 1 as @a at @e[limit=2,sort=random,tag=m$(map)keyr] run function kah:doors/wow_set/summon_item {key:0,name:[{storage:"lang",nbt:"item4",interpret:true}],item:"minecraft:clay_ball",count:1,extra:{custom_data:{trash:1},max_stack_size:1}}
