execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players add #gosh gosh.cfg.iresp 1
execute if score #gosh gosh.cfg.iresp matches 2.. run scoreboard players set #gosh gosh.cfg.iresp 0
execute if score #gosh gosh.cfg.iresp matches 1 run gamerule doImmediateRespawn true
execute if score #gosh gosh.cfg.iresp matches 0 run gamerule doImmediateRespawn false
function gosh_hub:api/settings
