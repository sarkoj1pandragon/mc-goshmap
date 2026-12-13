execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.keep 1
execute if score #gosh gosh.cfg.keep matches 2.. run scoreboard players set #gosh gosh.cfg.keep 0
execute if score #gosh gosh.cfg.keep matches 1 run gamerule keepInventory true
execute if score #gosh gosh.cfg.keep matches 0 run gamerule keepInventory false
function gosh_hub:api/settings
