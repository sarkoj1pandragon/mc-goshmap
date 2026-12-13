scoreboard players set #diff_silent gosh.hub.tmp 0
function gosh_hub:internal/lobby/sync_loadout_diff
execute if score #diff_ok gosh.hub.tmp matches 1 run scoreboard players operation #gosh gosh.cfg.diff = #req_diff gosh.hub.tmp
execute if score #diff_ok gosh.hub.tmp matches 1 if score #req_diff gosh.hub.tmp matches 1 run difficulty easy
execute if score #diff_ok gosh.hub.tmp matches 1 if score #req_diff gosh.hub.tmp matches 2 run difficulty normal
execute if score #diff_ok gosh.hub.tmp matches 1 if score #req_diff gosh.hub.tmp matches 3 run difficulty hard
execute if score #diff_ok gosh.hub.tmp matches 1 run playsound minecraft:ui.button.click master @s ~ ~ ~ 0.6 1.2
execute if score #diff_ok gosh.hub.tmp matches 1 run function gosh_hub:internal/lobby/menu
execute if score #diff_ok gosh.hub.tmp matches 0 run scoreboard players set @s gosh_hub 0
execute if score #diff_ok gosh.hub.tmp matches 0 run scoreboard players enable @s gosh_hub
