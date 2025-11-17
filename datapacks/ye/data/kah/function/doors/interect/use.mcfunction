execute on target store result score *temp debug run data get entity @s SelectedItem.components."minecraft:custom_data".key
$execute if score *temp debug matches $(key) run function kah:doors/interect/open {id:$(key)}
$execute unless score *temp debug matches $(key) on target run function kah:doors/interect/fail {id:$(key)}
$execute if score *temp debug matches $(key) if entity @s[nbt={data:{key:11}}] on target run function kah:doors/interect/gate
data remove entity @s interaction