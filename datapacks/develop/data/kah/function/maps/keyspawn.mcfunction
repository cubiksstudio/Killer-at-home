$function kah:doors/keys/summon {map:$(map),key:1, x:75,id:0}
$function kah:doors/keys/summon {map:$(map),key:2, x:75,id:1}
$function kah:doors/keys/summon {map:$(map),key:3, x:75,id:2}
$function kah:doors/keys/summon {map:$(map),key:4, x:75,id:3}
$function kah:doors/keys/summon {map:$(map),key:5, x:75,id:4}
$function kah:doors/keys/summon {map:$(map),key:6, x:75,id:5}
$function kah:doors/keys/summon {map:$(map),key:7, x:75,id:6}
$function kah:doors/keys/summon {map:$(map),key:8, x:75,id:7}
$function kah:doors/keys/summon {map:$(map),key:9, x:75,id:8}
$function kah:doors/keys/summon {map:$(map),key:10,x:75,id:9}
$function kah:doors/keys/summon {map:$(map),key:11,x:75,id:10}
$function kah:doors/keys/summon {map:$(map),key:12,x:75,id:11}
$function kah:doors/keys/summon {map:$(map),key:13,x:75,id:12}
$function kah:doors/keys/summon {map:$(map),key:14,x:75,id:13}
$function kah:doors/keys/summon {map:$(map),key:15,x:75,id:14}
$function kah:doors/keys/summon {map:$(map),key:16,x:75,id:15}
$function kah:doors/keys/summon {map:$(map),key:17,x:75,id:16}
$function kah:doors/keys/summon {map:$(map),key:18,x:75,id:17}
$function kah:doors/keys/summon {map:$(map),key:19,x:75,id:18}
$function kah:doors/keys/summon {map:$(map),key:20,x:75,id:19}

for i in range(12):
    $execute if score items st matches 1 run function kah:doors/keys/summon {map:$(map),key:h,x:75,id:21}
for i in range(12):
    $execute if score items st matches 1 run function kah:doors/keys/summon {map:$(map),key:s,x:75,id:22}
for i in range(12):
    $execute if score items st matches 1 run function kah:doors/keys/summon {map:$(map),key:r,x:75,id:23}
for i in range(12):
    $execute if score items st matches 1 run function kah:doors/keys/summon {map:$(map),key:c,x:75,id:24}