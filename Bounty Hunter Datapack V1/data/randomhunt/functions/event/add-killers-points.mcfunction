#say kill
scoreboard players set @a killedTarget 0
execute unless entity @a[scores={deathcount=1..},tag=target] run return 0
#say pointkill
scoreboard players operation @s points += VAR points_per_kill