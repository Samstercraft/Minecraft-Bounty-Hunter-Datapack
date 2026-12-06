function randomhunt:event/trigger-spawn-to-event
gamerule doImmediateRespawn true
kill @a
gamerule doImmediateRespawn false

team empty target
worldborder set 16
worldborder set 500 50
scoreboard objectives remove points
scoreboard objectives add points dummy "Points"
scoreboard objectives setdisplay sidebar points
scoreboard objectives setdisplay belowName points
scoreboard players set @a points 0
tag @a remove hasBeenHunted
tag @a remove target
scoreboard objectives remove numNotHunted
scoreboard objectives add numNotHunted dummy
scoreboard objectives add GAME_STARTED dummy
scoreboard players set VAR GAME_STARTED 1
scoreboard objectives remove deathcount
scoreboard objectives add deathcount deathCount
scoreboard objectives remove killedTarget
scoreboard objectives add killedTarget playerKillCount
scoreboard objectives remove timer
scoreboard objectives add timer dummy
scoreboard players set VAR timer 12000
scoreboard objectives remove timeMINS
scoreboard objectives remove timeSECS
scoreboard objectives add timeMINS dummy
scoreboard objectives add timeSECS dummy
scoreboard objectives remove timeMINS_DISPLAY
scoreboard objectives remove timeSECS_DISPLAY
scoreboard objectives add timeMINS_DISPLAY dummy
scoreboard objectives add timeSECS_DISPLAY dummy
bossbar remove randomhunt:timeleft
bossbar add randomhunt:timeleft "Time Until Next Target Is Chosen"
bossbar set randomhunt:timeleft max 12000
bossbar set randomhunt:timeleft players @a