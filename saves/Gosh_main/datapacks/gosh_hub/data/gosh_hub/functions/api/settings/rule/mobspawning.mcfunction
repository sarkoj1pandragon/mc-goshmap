execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.mobs 1
execute if score #gosh gosh.cfg.mobs matches 2.. run scoreboard players set #gosh gosh.cfg.mobs 0
execute if score #gosh gosh.cfg.mobs matches 1 run gamerule doMobSpawning true
execute if score #gosh gosh.cfg.mobs matches 0 run gamerule doMobSpawning false
function gosh_hub:api/settings
