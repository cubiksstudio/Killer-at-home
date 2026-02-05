import base64
import json
import requests

z = requests.get("https://sessionserver.mojang.com/session/minecraft/profile/a30777683faa44679deda2b8a34ea211").text
y = json.loads(z)["properties"][0]["value"]
a = json.loads(base64.b64decode(y.encode("utf-8")).decode("utf-8"))
b = '{"textures":{"SKIN":{"url":"'+a["textures"]["SKIN"]["url"]+"\"}}}"
print("\n\n\n\n")
#print(base64.b64encode(b.encode("utf-8")).decode("utf-8"))
print(a["textures"]["SKIN"]["url"])
print("\n\n\n\n")