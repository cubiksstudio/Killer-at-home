execute unless function kah:settings/op_check run return 1
tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage: "lang", nbt: "adminSettLogo", interpret: true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/crimson_stem"}, " ", {storage: "lang", nbt: "STendgameButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 101", hover_event: {action: "show_text", value: {storage: "lang", nbt: "STendgameButtonHover", interpret: true}}}, color: "#ce3131"}]
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/warped_wart_block"}, " ", {storage: "lang", nbt: "STstartgameButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 102", hover_event: {action: "show_text", value: {storage: "lang", nbt: "STstartgameButtonHover", interpret: true}}}, color: "#03d148"}]
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/magenta_glazed_terracotta"}, " ", {storage: "lang", nbt: "STbackButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 9999", hover_event: {action: "show_text", value: {storage: "lang", nbt: "STbackButtonHover", interpret: true}}}, color: "#bf3fca"}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""
