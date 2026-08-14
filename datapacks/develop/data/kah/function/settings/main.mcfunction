



tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage:"lang",nbt:"settings",interpret:true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"gameSettMenu",interpret:true,interpret:true,click_event:{action:run_command,command:"trigger settings set 1"},hover_event:{action:show_text,value:{storage:"lang",nbt:"gameSettMenuHover",interpret:true}},color:"#303262"}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"adminSettMenu",interpret:true,interpret:true,click_event:{action:run_command,command:"trigger settings set 2"},hover_event:{action:show_text,value:{storage:"lang",nbt:"adminSettMenuHover",interpret:true}},color:"#94E568"}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"localSettMenu",interpret:true,click_event:{action:run_command,command:"trigger settings set 3"},hover_event:{action:show_text,value:{storage:"lang",nbt:"localSettMenuHover",interpret:true}},color:"#FFCC3D"}]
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