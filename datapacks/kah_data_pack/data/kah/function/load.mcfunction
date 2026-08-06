team add died
team modify died color gray
team modify died prefix "\u2620"
team modify died collisionRule never
team modify died friendlyFire false
team add lobby
team modify lobby color white
team modify lobby prefix "\u2666"
team modify lobby collisionRule never
team modify lobby friendlyFire false
team add kids
team modify kids color green
team modify kids prefix "\u263b"
team modify kids collisionRule never
team modify kids friendlyFire false
team modify kids nametagVisibility hideForOtherTeams
team add murder
team modify murder color red
team modify murder prefix "\u1f5e1"
team modify murder collisionRule never
team modify murder friendlyFire false
team modify murder seeFriendlyInvisibles true
team modify murder nametagVisibility hideForOtherTeams
scoreboard objectives add main dummy
scoreboard objectives add round dummy
scoreboard objectives add op dummy
scoreboard objectives add furmur dummy
scoreboard objectives add st dummy
scoreboard objectives add hp health
scoreboard objectives add hp2 dummy
scoreboard objectives add vote dummy
scoreboard objectives add mrole dummy
scoreboard objectives add krole dummy
scoreboard objectives add settings trigger
scoreboard objectives add st dummy
scoreboard objectives add block minecraft.custom:minecraft.damage_blocked_by_shield
stopwatch create vote
scoreboard players set stage main 0
function kah:lang/ru
function kah:settings/reset
