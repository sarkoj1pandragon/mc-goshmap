execute unless data storage gosh_alarm:runtime info{state:"active"} run return 0
execute unless entity @a[gamemode=!creative,gamemode=!spectator,limit=1] run function gosh_alarm:internal/idle
execute as @a[gamemode=!creative,gamemode=!spectator,limit=1] at @s run function gosh_alarm:internal/player
