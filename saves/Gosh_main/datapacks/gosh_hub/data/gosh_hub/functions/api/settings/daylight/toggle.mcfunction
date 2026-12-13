execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.day 1
execute if score #gosh gosh.cfg.day matches 2.. run scoreboard players set #gosh gosh.cfg.day 0
execute if score #gosh gosh.cfg.day matches 1 run gamerule doDaylightCycle true
execute if score #gosh gosh.cfg.day matches 0 run gamerule doDaylightCycle false
function gosh_hub:api/settings
