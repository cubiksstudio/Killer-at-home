path = input()
with open(path,mode="r+") as f:
    content = f.read()
    f.seek(0)
    f.write("Новый текст\n")
    f.truncate()  