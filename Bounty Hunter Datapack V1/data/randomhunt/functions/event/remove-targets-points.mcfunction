scoreboard players operation @s points -= VAR points_per_death
scoreboard players set @a deathcount 0
title @a[team=!target] title {"text":"The target has died","color":"dark_red","bold":true,"italic":false,"obfuscated":false}
team empty target
tag @a remove target
execute store result score VAR numNotHunted run execute if entity @a[tag=!hasBeenHunted]
execute if score VAR numNotHunted = 0 CONST run function randomhunt:event/end