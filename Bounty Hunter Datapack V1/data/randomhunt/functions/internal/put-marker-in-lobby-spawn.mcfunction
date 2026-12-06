data merge entity @s {Tags:["COORDS"],data:{StoredCoords:[0d,0d,0d]}}
execute store result entity @s data.StoredCoords[0] double 1 run scoreboard players get VAR lobbySpawnX
execute store result entity @s data.StoredCoords[1] double 1 run scoreboard players get VAR lobbySpawnY
execute store result entity @s data.StoredCoords[2] double 1 run scoreboard players get VAR lobbySpawnZ
data modify entity @s Pos set from entity @s data.StoredCoords