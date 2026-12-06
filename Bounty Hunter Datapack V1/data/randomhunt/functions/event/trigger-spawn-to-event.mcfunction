# prev execed in lobbydim
execute in minecraft:overworld run forceload add 0 0
execute in minecraft:overworld positioned 0 20 0 summon marker run function randomhunt:internal/put-marker-in-event-spawn
execute at @e[tag=COORDS,limit=1] run setworldspawn
execute at @e[tag=COORDS,limit=1] run spawnpoint @a ~ ~ ~
execute at @e[tag=COORDS,limit=1] run worldborder center ~ ~
gamerule spawnRadius 5
kill @e[tag=COORDS]