$function kah:maps/escape/reset/map$(map)
$function kah:maps/doorset/map$(map)
$execute unless score gamemode main matches 1 run function kah:maps/wowset/map$(map)
$execute if score gamemode main matches 1 run function kah:maps/hideset/map$(map)