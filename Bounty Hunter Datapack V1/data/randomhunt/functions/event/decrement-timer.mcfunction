# MINECRAFT/TICK

execute unless score VAR GAME_STARTED = 1 CONST run return 0

scoreboard players remove VAR timer 1
execute if score VAR timer <= 0 CONST run function randomhunt:event/set-hunter