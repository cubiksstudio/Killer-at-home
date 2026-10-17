$execute store result score temp main run function kah:doors/keys/list_size {map:$(map),key:$(key)}
scoreboard players add temp main 1
$execute store result storage itempos map$(map).key$(key).count int 1 run scoreboard players get temp main
$data modify storage itempos map$(map).key$(key).list append from entity @s Pos