$execute align xyz run summon minecraft:block_display ~.5 ~.5 ~.5 {block_state: {Name: "$(block)", Properties: $(prop)}, transformation: {left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], translation: $(pos)},Tags:["doorGate$(key)","doorGate"]}
setblock ~ ~ ~ barrier
