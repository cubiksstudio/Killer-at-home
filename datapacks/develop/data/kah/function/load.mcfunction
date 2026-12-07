team add died
team modify died color gray
team modify died prefix "☠"
team modify died collisionRule never
team modify died friendlyFire false

team add lobby
team modify lobby color white
team modify lobby prefix "♦"
team modify lobby collisionRule never
team modify lobby friendlyFire false

team add kids
team modify kids color green
team modify kids prefix "☻"
team modify kids collisionRule never
team modify kids friendlyFire false
team modify kids nametagVisibility hideForOtherTeams

team add murder
team modify murder color red
team modify murder prefix "🗡"
team modify murder collisionRule never
team modify murder friendlyFire false
team modify murder seeFriendlyInvisibles true
team modify murder nametagVisibility hideForOtherTeams

scoreboard objectives add main dummy
scoreboard objectives add round dummy
scoreboard objectives add air dummy
scoreboard objectives add op dummy
scoreboard objectives add furmur dummy
scoreboard objectives add st dummy
scoreboard objectives add hp health
scoreboard objectives add hp2 dummy
scoreboard objectives add vote dummy
scoreboard objectives add mrole dummy
scoreboard objectives add krole dummy
scoreboard objectives add playerData dummy
scoreboard objectives add settings trigger
scoreboard objectives add st dummy
scoreboard objectives add ready dummy
scoreboard objectives add block minecraft.custom:minecraft.damage_blocked_by_shield
scoreboard objectives add tp minecraft.used:minecraft.carrot_on_a_stick 
scoreboard objectives add tpLast dummy
scoreboard objectives add died deathCount
scoreboard objectives add hide dummy

stopwatch create vote
stopwatch create game
stopwatch create smoke
stopwatch create heal

#scoreboard players set stage main 0
scoreboard players set 10 main 60
scoreboard players set 10 main 10
scoreboard players set 1 main 1
scoreboard players set playerData main 2

function kah:lang/en

#function kah:settings/reset