



tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage:"lang",nbt:"settings",interpret:true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"gameSettMenu",interpret:true,interpret:true,click_event:{action:run_command,command:"trigger settings set 1"}}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"adminSettMenu",interpret:true,interpret:true,click_event:{action:run_command,command:"trigger settings set 2"}}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"localSettMenu",interpret:true,click_event:{action:run_command,command:"trigger settings set 3"}}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""



#|---------------------------
#| ======= Настройки =======
#|---------------------------
#|
#| == Настройки игры
#|
#| == Админ панель
#|
#| == Локальные Настройки
#|
#|---------------------------