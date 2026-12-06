execute in randomhunt:lobby run forceload add 0 0
execute in randomhunt:lobby positioned 0 20 0 summon marker run function randomhunt:internal/put-marker-in-lobby-spawn
execute at @e[tag=COORDS,limit=1] run setworldspawn
execute at @e[tag=COORDS,limit=1] run spawnpoint @a ~ ~ ~
gamerule spawnRadius 0
kill @e[tag=COORDS]