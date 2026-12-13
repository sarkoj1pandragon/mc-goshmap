execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
scoreboard players set #req_diff gosh.hub.tmp 0
scoreboard players set #diff_silent gosh.hub.tmp 0
function gosh_hub:internal/lobby/sync_loadout_diff
execute if score #diff_ok gosh.hub.tmp matches 1 run scoreboard players set #gosh gosh.cfg.diff 0
execute if score #diff_ok gosh.hub.tmp matches 1 run difficulty peaceful
function gosh_hub:api/settings
