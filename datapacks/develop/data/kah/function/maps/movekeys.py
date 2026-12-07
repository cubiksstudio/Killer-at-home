import nbtlib
from nbtlib.tag import Double, List
nbt_file = nbtlib.load(r"D:\PrismLauncher\instances\.Карты\.minecraft\saves\Killer at home\data\minecraft\command_storage.dat")

data = nbt_file[""]["data"]["contents"]["itempos"]["map2"]

x = -320
z = 320

for key in data:
    for i in data[key]["list"]:
        i[0] = Double(i[0]+x)
        i[2] = Double(i[2]+z)

nbt_file.save()