function kah:settings/op_check


tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage:"lang",nbt:"adminSettLogo",interpret:true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STendgameButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 101"}}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STstartgameButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 102"}}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STbackButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 9999"}}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""