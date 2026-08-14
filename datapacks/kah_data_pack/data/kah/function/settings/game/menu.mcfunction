function kah:settings/op_check
tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage: "lang", nbt: "gameSettLogo", interpret: true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "MaxTime", interpret: true}, " : ", {storage: "lang", nbt: "STtimerButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 4"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STtimerButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "OverTime", interpret: true}, " : ", {storage: "lang", nbt: "STovertimeButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 5"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STovertimeButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "voteTime", interpret: true}, " : ", {storage: "lang", nbt: "STvoteTimeButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 10"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STvoteTimeButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "Keys", interpret: true}, " : ", {storage: "lang", nbt: "STkeepKeysButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 6"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STkeepKeysButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "items", interpret: true}, " : ", {storage: "lang", nbt: "STitemsButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 8"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STitemsButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "settings", nbt: "Start", interpret: true}, " : ", {storage: "lang", nbt: "STstartButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 7"}, hover_event: {action: "show_text", value: {storage: "lang", nbt: "STstartButtonHover", interpret: true}}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "lang", nbt: "STlangButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 9"}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/magenta_glazed_terracotta"}, " ", {storage: "lang", nbt: "STbackButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 9999"}, color: "#bf3fca"}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""
