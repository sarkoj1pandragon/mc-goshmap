execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.wcycle 1
execute if score #gosh gosh.cfg.wcycle matches 2.. run scoreboard players set #gosh gosh.cfg.wcycle 0
execute if score #gosh gosh.cfg.wcycle matches 1 run gamerule doWeatherCycle true
execute if score #gosh gosh.cfg.wcycle matches 0 run gamerule doWeatherCycle false
function gosh_hub:api/settings
