execute unless function kah:settings/op_check run return 1
tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage: "lang", nbt: "adminSettLogo", interpret: true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/crimson_stem"}, " ", {storage: "lang", nbt: "STendgameButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 101"}, color: "#ce3131"}]
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/warped_wart_block"}, " ", {storage: "lang", nbt: "STstartgameButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 102"}, color: "#03d148"}]
tellraw @s "#| == "
tellraw @s ["#| == ", {sprite: "block/magenta_glazed_terracotta"}, " ", {storage: "lang", nbt: "STbackButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 9999"}, color: "#bf3fca"}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""
