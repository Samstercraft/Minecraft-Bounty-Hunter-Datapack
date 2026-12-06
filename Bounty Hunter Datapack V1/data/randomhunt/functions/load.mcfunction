scoreboard objectives add points dummy "Points"
scoreboard objectives setdisplay sidebar
scoreboard objectives setdisplay belowName

scoreboard objectives add points_per_kill dummy
scoreboard objectives add points_per_death dummy
scoreboard objectives add point_on_survive dummy
execute unless score VAR points_per_death = VAR points_per_death run scoreboard players set VAR points_per_death 0
execute unless score VAR points_per_kill = VAR points_per_kill run scoreboard players set VAR points_per_kill 0
execute unless score VAR point_on_survive = VAR point_on_survive run scoreboard players set VAR point_on_survive 1

scoreboard objectives add CONST dummy
scoreboard players set 0 CONST 0
scoreboard players set 1 CONST 1
scoreboard players set 20 CONST 20
scoreboard players set 60 CONST 60

scoreboard objectives add lobbySpawnX dummy
scoreboard objectives add lobbySpawnY dummy
scoreboard objectives add lobbySpawnZ dummy
scoreboard objectives add eventSpawnX dummy
scoreboard objectives add eventSpawnY dummy
scoreboard objectives add eventSpawnZ dummy

execute unless score VAR lobbySpawnX < 0 CONST unless score VAR lobbySpawnX >= 0 CONST run scoreboard players set VAR lobbySpawnX 0
execute unless score VAR lobbySpawnY < 0 CONST unless score VAR lobbySpawnY >= 0 CONST run scoreboard players set VAR lobbySpawnY 100
execute unless score VAR lobbySpawnZ < 0 CONST unless score VAR lobbySpawnZ >= 0 CONST run scoreboard players set VAR lobbySpawnZ 0
execute unless score VAR eventSpawnX < 0 CONST unless score VAR eventSpawnX >= 0 CONST run scoreboard players set VAR eventSpawnX 0
execute unless score VAR eventSpawnY < 0 CONST unless score VAR eventSpawnY >= 0 CONST run scoreboard players set VAR eventSpawnY 64
execute unless score VAR eventSpawnZ < 0 CONST unless score VAR eventSpawnZ >= 0 CONST run scoreboard players set VAR eventSpawnZ 0

scoreboard objectives add spawnpointIsInLobbyBoolean dummy
execute unless score VAR spawnpointIsInLobbyBoolean >= 0 CONST run scoreboard players set VAR spawnpointIsInLobbyBoolean 1

team add target "Target"
team modify target color red

execute in randomhunt:lobby run forceload add 0 0 0 0
kill @e[type=marker]
execute in randomhunt:lobby run summon marker 0 0 0 {Tags:["timer"]}
function randomhunt:internal/reset-all-books

function randomhunt:event/trigger-spawn-to-lobby

say Successfully loaded the datapack