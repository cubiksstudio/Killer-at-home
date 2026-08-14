function kah:settings/op_check
tellraw @s "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n"
tellraw @s "#|---------------------------"
tellraw @s {storage: "lang", nbt: "langLogo", interpret: true}
tellraw @s "#|---------------------------"
tellraw @s "#| == "
tellraw @s ["#| == ", {text: "\u0420\u0443\u0441\u0441\u043a\u0438\u0439", click_event: {action: "run_command", command: "trigger settings set 1001"}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {text: "Debug", click_event: {action: "run_command", command: "trigger settings set 1002"}}]
tellraw @s "#| == "
tellraw @s ["#| == ", {storage: "lang", nbt: "STbackButton", interpret: true, click_event: {action: "run_command", command: "trigger settings set 1"}, color: "#bf3fca"}]
tellraw @s "#| == "
tellraw @s "#|---------------------------"
tellraw @s ""
