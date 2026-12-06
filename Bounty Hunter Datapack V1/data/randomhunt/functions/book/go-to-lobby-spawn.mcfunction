execute in randomhunt:lobby run forceload add 0 0
execute in randomhunt:lobby positioned 0 20 0 summon marker run function randomhunt:internal/put-marker-in-lobby-spawn
tp @s @e[tag=COORDS,limit=1]
kill @e[tag=COORDS]