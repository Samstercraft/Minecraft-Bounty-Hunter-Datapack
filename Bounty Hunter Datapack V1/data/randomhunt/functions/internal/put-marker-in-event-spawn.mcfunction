data merge entity @s {Tags:["COORDS"],data:{StoredCoords:[0d,0d,0d]}}
execute store result entity @s data.StoredCoords[0] double 1 run scoreboard players get VAR eventSpawnX
execute store result entity @s data.StoredCoords[1] double 1 run scoreboard players get VAR eventSpawnY
execute store result entity @s data.StoredCoords[2] double 1 run scoreboard players get VAR eventSpawnZ
#execute in minecraft:overworld run forceload add 0 0
#execute in minecraft:overworld run teleport @s 0 0 0
data modify entity @s Pos set from entity @s data.StoredCoords