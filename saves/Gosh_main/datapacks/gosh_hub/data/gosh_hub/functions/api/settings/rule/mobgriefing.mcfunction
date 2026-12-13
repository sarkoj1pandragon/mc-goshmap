execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.grief 1
execute if score #gosh gosh.cfg.grief matches 2.. run scoreboard players set #gosh gosh.cfg.grief 0
execute if score #gosh gosh.cfg.grief matches 1 run gamerule mobGriefing true
execute if score #gosh gosh.cfg.grief matches 0 run gamerule mobGriefing false
function gosh_hub:api/settings
