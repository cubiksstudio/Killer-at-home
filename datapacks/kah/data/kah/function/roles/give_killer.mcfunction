team join murder @s
give @s minecraft:stone_axe[unbreakable={},use_cooldown={seconds:0.3}]
effect give @a minecraft:instant_health 3 10

#1
execute if entity @s[scores={mrole=1}] if score *var infect matches 0 run give @s minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 4
execute if score *var infect matches 0 if entity @s[scores={mrole=1}] at @s as @a run give @p minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 2

execute if entity @s[scores={mrole=1}] if score *var infect matches 1 run give @s minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 8

execute if entity @s[scores={mrole=1}] run give @s splash_potion[potion_contents={custom_color:6389753,custom_effects:[{id:nausea,duration:260,amplifier:1,show_particles:0b,show_icon:0b},{id:blindness,duration:200,amplifier:1,show_particles:0b,show_icon:0b},{id:slowness,duration:200,amplifier:1,show_particles:0b,show_icon:0b}]},custom_name={storage:"lang",nbt:"posion1",interpret:true},consumable={consume_seconds:0.5}] 7
execute if entity @s[scores={mrole=1}] run give @s potion[potion_contents={custom_color:3847130,custom_effects:[{id:invisibility,duration:650,amplifier:1,show_particles:0b}]},custom_name={storage:"lang",nbt:"posion2",interpret:true},consumable={consume_seconds:0.5}] 5
execute if entity @s[scores={mrole=1}] run give @s potion[potion_contents={custom_color:16701501,custom_effects:[{id:speed,duration:370,amplifier:2,show_particles:0b}]},custom_name={storage:"lang",nbt:"posion3",interpret:true},consumable={consume_seconds:0.5}] 5


#2
execute if entity @s[scores={mrole=2}] run give @s minecraft:firework_star[custom_data={Trap:2},item_name={storage:"lang",nbt:"smoke1",interpret:true},max_stack_size=4] 4
execute if entity @s[scores={mrole=2}] run give @s minecraft:bone_meal[custom_data={Trap:3},item_name={storage:"lang",nbt:"smoke2",interpret:true},max_stack_size=3] 3
execute if entity @s[scores={mrole=2}] run give @s minecraft:prismarine_crystals[custom_data={Trap:4},item_name={storage:"lang",nbt:"trap2",interpret:true}] 3


#3
execute if entity @s[scores={mrole=3}] if score *var infect matches 0 run give @s minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 9

execute if score *var infect matches 0 if entity @s[scores={mrole=3}] at @s as @a run give @p minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 2

execute if entity @s[scores={mrole=3}] if score *var infect matches 1 run give @s minecraft:player_head[minecraft:custom_name={storage:"lang",nbt:"trap1",interpret:true},profile={id:[I;-1902695932,353127420,-1260894393,-414268005],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvODVhOGJlNGIzNjY2ZWVmMjAxOTljODRkNTllZmM3Yzc3MWY0ZTNmMjkwZjk2ODhmYjEyYTk3ZjY1Y2RkNjRjNyJ9fX0="}]},minecraft:custom_data={Trap:1}] 8

execute if entity @s[scores={mrole=3}] run give @s minecraft:player_head[item_name={storage:"lang",nbt:"trap3",interpret:true},profile={id:[I;-128173621,-1805303365,-1158108743,-1279313879],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI2ZGUzZTY4Yzk3MTZiNGZjZTU4NjMwZGFhMTM4MmZhYTUwYWE4MzdkMDc2NGIzZGU3MGFlZjQ1YzM2MTk5NSJ9fX0="}]},custom_data={Trap:5}] 4
execute if entity @s[scores={mrole=3}] at @s as @a run give @p minecraft:player_head[item_name={storage:"lang",nbt:"trap3",interpret:true},profile={id:[I;-128173621,-1805303365,-1158108743,-1279313879],properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6eyJTS0lOIjp7InVybCI6Imh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYTI2ZGUzZTY4Yzk3MTZiNGZjZTU4NjMwZGFhMTM4MmZhYTUwYWE4MzdkMDc2NGIzZGU3MGFlZjQ1YzM2MTk5NSJ9fX0="}]},custom_data={Trap:5}] 1

execute if entity @s[scores={mrole=3}] run give @s minecraft:prismarine_crystals[custom_data={Trap:4},item_name={storage:"lang",nbt:"trap2",interpret:true}] 6
execute if entity @s[scores={mrole=3}] at @s as @a run give @p minecraft:prismarine_crystals[custom_data={Trap:4},item_name={storage:"lang",nbt:"trap2",interpret:true}] 2

#4
execute if entity @s[scores={mrole=4}] run item replace entity @s container.4 with ender_pearl 6
execute if entity @s[scores={mrole=4}] run item replace entity @s container.5 with amethyst_shard[custom_data={fire:1},item_name={storage:"lang",nbt:"shot",interpret:true}] 10
execute if entity @s[scores={mrole=4}] at @s as @a run give @p amethyst_shard[custom_data={fire:1},item_name={storage:"lang",nbt:"shot",interpret:true}] 2

execute as @s[scores={mrole=4}] run give @s minecraft:tube_coral[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.crimson_forest.mood"},use_remainder={id:"minecraft:tube_coral",components:{custom_data:{tp:1}}},item_name={storage:"lang",nbt:"tp1",interpret:true}]
execute as @s[scores={mrole=4}] run give @s minecraft:fire_coral[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.warped_forest.mood"},use_remainder={id:"minecraft:fire_coral",components:{custom_data:{tp:2}}},item_name={storage:"lang",nbt:"tp2",interpret:true}]
execute as @s[scores={mrole=4}] run give @s minecraft:horn_coral_fan[consumable={animation:bow,consume_seconds:2,has_consume_particles:false,sound:"minecraft:ambient.nether_wastes.mood"},use_remainder={id:"minecraft:horn_coral_fan",components:{custom_data:{tp:3}}},item_name={storage:"lang",nbt:"tp3",interpret:true}]