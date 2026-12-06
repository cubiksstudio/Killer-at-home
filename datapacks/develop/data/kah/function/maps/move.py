path = input()
with open(path, "r", encoding="utf-8") as f:
    lines = f.readlines()

offx = int(input())
offy = int(input())
offz = int(input())

new_lines = []
for line in lines:

    spl = line.split()

    if len(spl) <= 3 or not (spl[0] in ["execute","summon","fill","setblock","clone"]):
        new_lines.append(line)
        continue
    
    offset = 0
    if spl[0] in ["execute","summon"]:
        offset = 1

    spl[1+offset] = str( float(spl[1+offset]) + offx )
    spl[2+offset] = str( float(spl[2+offset]) + offy )
    spl[3+offset] = str( float(spl[3+offset]) + offz )
    
    if spl[0] in ["fill","cloneclone"]:
        spl[4] = str( float(spl[4]) + offx )
        spl[5] = str( float(spl[5]) + offy )
        spl[6] = str( float(spl[6]) + offz )

    new_line = " ".join(spl).replace(".0","") + "\n"
    new_lines.append(new_line)


with open(path, "w", encoding="utf-8") as f:
    f.writelines(new_lines)