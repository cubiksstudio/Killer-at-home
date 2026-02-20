function kah:settings/op_check


tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage:"lang",nbt:"gameSettLogo",interpret:true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STtimerButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 4"}}," : ",{storage:"settings",nbt:"MaxTime",interpret:true}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STovertimeButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 5"}}," : ",{storage:"settings",nbt:"OverTime",interpret:true}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STkeepKeysButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 6"}}," : ",{storage:"settings",nbt:"Keys",interpret:true}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STitemsButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 8"}}," : ",{storage:"settings",nbt:"items",interpret:true}]
tellraw @s "#| == "
tellraw @s ["#| == ",{storage:"lang",nbt:"STstartButton",interpret:true,click_event:{action:run_command,command:"trigger settings set 7"}}," : ",{storage:"settings",nbt:"Start",interpret:true}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""