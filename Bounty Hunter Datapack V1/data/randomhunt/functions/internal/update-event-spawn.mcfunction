execute store result score VAR eventSpawnX run data get entity @s Pos[0]
execute store result score VAR eventSpawnY run data get entity @s Pos[1]
execute store result score VAR eventSpawnZ run data get entity @s Pos[2]
execute in minecraft:overworld run forceload remove all
execute in minecraft:overworld run forceload add ~ ~
function randomhunt:event/trigger-spawn-to-event
execute if score VAR spawnpointIsInLobbyBoolean = 1 CONST run function randomhunt:event/trigger-spawn-to-lobby
kill @s[type=marker]