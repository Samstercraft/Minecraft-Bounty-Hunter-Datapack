kill @e[type=item,nbt={Item:{tag:{admin:1b}}}]
execute as @e[tag=LOBBYSPAWN] at @s run function randomhunt:internal/update-lobby-spawn
execute as @e[tag=EVENTSPAWN] at @s run function randomhunt:internal/update-event-spawn

execute unless score VAR GAME_STARTED = 1 CONST run return 0

execute as @a[scores={killedTarget=1..}] run function randomhunt:event/add-killers-points
execute as @a[scores={deathcount=1..},tag=target] run function randomhunt:event/remove-targets-points

execute store result bossbar randomhunt:timeleft value run scoreboard players get VAR timer

#scoreboard players operation VAR timeMINS = VAR timer
#scoreboard players operation VAR timeMINS /= 20 CONST
#scoreboard players operation VAR timeMINS /= 60 CONST
#scoreboard players operation VAR timeMINS_DISPLAY = VAR timeMINS
#scoreboard players operation VAR timeSECS = VAR timeMINS
#scoreboard players operation VAR timeSECS /= 60 CONST
#scoreboard players operation VAR timeSECS_DISPLAY = VAR timeSECS

#bossbar set randomhunt:timeleft name [{"text":"Next Target Chosen In ","italic":false},{"score":{"name":"VAR","objective":"timerMINS"}},{"text":"m "},{"score":{"name":"VAR","objective":"timeSECS"}},{"text":"s"}]