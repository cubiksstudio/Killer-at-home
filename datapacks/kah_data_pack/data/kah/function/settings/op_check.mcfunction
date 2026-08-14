execute if score @s op matches 1 run return 1
tellraw @s {storage: "lang", nbt: "opNeeded", interpret: true, interpret: true, click_event: {action: "run_command", command: "function kah:op"}, color: "red"}
return fail
