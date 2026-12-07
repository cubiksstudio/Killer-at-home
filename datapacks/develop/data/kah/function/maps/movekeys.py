import nbtlib
nbt_file = nbtlib.load(r"D:\PrismLauncher\instances\.Карты\.minecraft\saves\Killer at home\data\minecraft\command_storage.dat")

data = nbt_file[""]["data"]["contents"]["itempos"]["map1"]

for key in data:
    for i in data[key]["list"]:
        print(i)