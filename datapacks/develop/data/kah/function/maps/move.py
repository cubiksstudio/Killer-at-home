path = input()
with open(path, "r", encoding="utf-8") as f:
    lines = f.readlines()

off = list(map(int,list(input().split())))

new_lines = []
for line in lines:

    spl = line.split()

    if len(spl) <= 3 or not (spl[0] in ["execute","summon","fill","setblock","clone"]):
        new_lines.append(line)
        continue
    
    offset = 1
    if spl[0] in ["execute","summon"]:
        offset = 2

    for i in range(3):
        if spl[i+offset].find(".") == -1:
            spl[i+offset] = str( int(spl[i+offset].replace(".0","")) + off[i] )
        else:
            spl[i+offset] = str( float(spl[i+offset]) + off[i] )
    
    if spl[0] in ["fill","clone"]:
        spl[4] = str( int(spl[4]) + off[0] )
        spl[5] = str( int(spl[5]) + off[1] )
        spl[6] = str( int(spl[6]) + off[2] )

    new_line = " ".join(spl) + "\n"
    new_lines.append(new_line)


with open(path, "w", encoding="utf-8") as f:
    f.writelines(new_lines)