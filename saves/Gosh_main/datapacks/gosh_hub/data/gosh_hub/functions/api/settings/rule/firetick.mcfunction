execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.fire 1
execute if score #gosh gosh.cfg.fire matches 2.. run scoreboard players set #gosh gosh.cfg.fire 0
execute if score #gosh gosh.cfg.fire matches 1 run gamerule doFireTick true
execute if score #gosh gosh.cfg.fire matches 0 run gamerule doFireTick false
function gosh_hub:api/settings
