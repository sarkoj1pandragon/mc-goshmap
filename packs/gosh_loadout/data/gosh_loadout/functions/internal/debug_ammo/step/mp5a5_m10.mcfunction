execute unless data storage gosh_loadout:runtime {info:{state:"active"}} run return 0
scoreboard players set #dbg_delta gosh.lo.tmp -10
data modify storage gosh_loadout:work dbg_gun set value "mp5a5"
function gosh_loadout:internal/debug_ammo/apply_step
