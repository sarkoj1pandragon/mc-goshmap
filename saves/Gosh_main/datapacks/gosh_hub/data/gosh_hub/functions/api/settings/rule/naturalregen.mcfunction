execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.regen 1
execute if score #gosh gosh.cfg.regen matches 2.. run scoreboard players set #gosh gosh.cfg.regen 0
execute if score #gosh gosh.cfg.regen matches 1 run gamerule naturalRegeneration true
execute if score #gosh gosh.cfg.regen matches 0 run gamerule naturalRegeneration false
function gosh_hub:api/settings
