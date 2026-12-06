execute store result score VAR lobbySpawnX run data get entity @s Pos[0]
execute store result score VAR lobbySpawnY run data get entity @s Pos[1]
execute store result score VAR lobbySpawnX run data get entity @s Pos[2]
execute in randomhunt:lobby run forceload remove all
execute in randomhunt:lobby run forceload add ~ ~
function randomhunt:event/trigger-spawn-to-lobby
execute if score VAR spawnpointIsInLobbyBoolean = 0 CONST run function randomhunt:event/trigger-spawn-to-event
kill @s[type=marker]