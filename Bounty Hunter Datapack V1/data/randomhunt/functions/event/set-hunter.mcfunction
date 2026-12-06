scoreboard players operation @a[tag=target,limit=1] points += VAR point_on_survive

execute store result score VAR numNotHunted run execute if entity @a[tag=!hasBeenHunted]
execute if score VAR numNotHunted = 0 CONST run function randomhunt:event/end
execute if score VAR numNotHunted = 0 CONST run return 0

tag @a remove target
tag @a[tag=!hasBeenHunted,limit=1,sort=random] add target
tag @a[tag=target] add hasBeenHunted
team empty target
team join target @a[tag=target,limit=1]
scoreboard objectives remove deathcount
scoreboard objectives add deathcount deathCount
scoreboard objectives remove killedTarget
scoreboard objectives add killedTarget playerKillCount
title @a times 0.3s 5s 1s
title @a[tag=!target] title [{"text":"New target: ","color":"dark_blue","bold":false,"italic":false},{"selector":"@a[tag=target,limit=1]","color":"dark_red","bold":true,"italic":false}]
title @a[tag=!target] subtitle [{"text":"Goal: ","color":"dark_blue","bold":false,"italic":false},{"text":"Kill the target","bold":false,"italic":false}]
title @a[tag=target] title {"text":"You are the target","color":"dark_red","bold":true,"italic":false}
title @a[tag=target] subtitle [{"text":"Goal: ","color":"dark_blue","bold":true,"italic":false},{"text":"SURVIVE","color":"dark_red","bold":true,"italic":false}]
scoreboard players set VAR timer 12000