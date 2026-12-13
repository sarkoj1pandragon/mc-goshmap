execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.wel 1
execute if score #gosh gosh.cfg.wel matches 2.. run scoreboard players set #gosh gosh.cfg.wel 0
function gosh_hub:api/settings
