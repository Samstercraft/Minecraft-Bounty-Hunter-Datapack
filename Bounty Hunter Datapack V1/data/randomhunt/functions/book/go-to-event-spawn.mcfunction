execute in minecraft:overworld run forceload add 0 0
execute in minecraft:overworld positioned 0 20 0 summon marker run function randomhunt:internal/put-marker-in-event-spawn
tp @s @e[tag=COORDS,limit=1]
kill @e[tag=COORDS]