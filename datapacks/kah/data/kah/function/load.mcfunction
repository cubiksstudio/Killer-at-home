team add died
team add lobby
team add kids
team add murder
team modify died color gray
team modify kids color green
team modify murder color red
team modify murder prefix "🗡"
team modify died prefix "☠"
team modify kids prefix "☻"
team modify lobby prefix "♦"
team modify kids collisionRule never
team modify lobby collisionRule never
team modify murder collisionRule never
team modify lobby friendlyFire false
team modify kids friendlyFire false
team modify murder friendlyFire false
team modify murder seeFriendlyInvisibles true
team modify murder nametagVisibility hideForOtherTeams
team modify kids nametagVisibility hideForOtherTeams


scoreboard objectives add math dummy
scoreboard objectives add air dummy
scoreboard objectives add died deathCount
scoreboard objectives add role dummy
scoreboard objectives add help dummy
scoreboard objectives add start dummy
scoreboard objectives add lang dummy
scoreboard objectives add win dummy
scoreboard objectives add timer dummy
scoreboard objectives add tstart dummy
scoreboard objectives add infect dummy
scoreboard objectives add map dummy
scoreboard objectives add elev dummy
scoreboard objectives add op dummy
scoreboard objectives add ready dummy
scoreboard objectives add furmur dummy
scoreboard objectives add vote dummy
scoreboard objectives add mrole dummy
scoreboard objectives add hp health
scoreboard objectives add hp2 dummy
scoreboard objectives add plr dummy
scoreboard objectives add debug dummy
scoreboard objectives add block minecraft.custom:minecraft.damage_blocked_by_shield

scoreboard players set *var2 tstart 20
scoreboard players set *20 timer 20
scoreboard players set *60 timer 60
scoreboard players set *10 timer 10
scoreboard players set *1200 timer 1200
scoreboard players set *1 air 1
scoreboard players set *2 air 2
scoreboard players set 2 math 2
execute unless score *var lang matches 1.. run scoreboard players set *var lang 2

forceload add -12 171 -45 204
forceload add 9 57 -46 -29


scoreboard objectives add op_mode trigger
scoreboard objectives add furmur_dil trigger

function kah:util/lang/debug