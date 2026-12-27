scoreboard players operation #falls gosh.ch.tmp = @s gosh.ch.falls
scoreboard players reset @s gosh.ch.falls
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} run return 0
execute if data storage gosh_chapter:state run{chapter_stage:0} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute if entity @s[gamemode=spectator] run return 0
execute store result score #deaths gosh.ch.tmp run data get storage gosh_chapter:state run.deaths
scoreboard players operation #deaths gosh.ch.tmp += #falls gosh.ch.tmp
execute store result storage gosh_chapter:state run.deaths int 1 run scoreboard players get #deaths gosh.ch.tmp
