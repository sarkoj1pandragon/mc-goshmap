function gosh_loadout:internal/ammo/ensure_quotas
execute unless data storage gosh_loadout:runtime dbg_tab run data modify storage gosh_loadout:runtime dbg_tab set from storage gosh_loadout:state tier
scoreboard players set #dbg_val gosh.lo.tmp 0
execute if data storage gosh_loadout:runtime {dbg_tab:1} run function gosh_loadout:internal/debug_ammo/read_t1
execute if data storage gosh_loadout:runtime {dbg_tab:2} run function gosh_loadout:internal/debug_ammo/read_t2
execute if data storage gosh_loadout:runtime {dbg_tab:3} run function gosh_loadout:internal/debug_ammo/read_t3
scoreboard players operation #dbg_val gosh.lo.tmp += #dbg_delta gosh.lo.tmp
execute if score #dbg_val gosh.lo.tmp matches ..-1 run scoreboard players set #dbg_val gosh.lo.tmp 0
execute if score #dbg_val gosh.lo.tmp matches 601.. run scoreboard players set #dbg_val gosh.lo.tmp 600
execute if data storage gosh_loadout:runtime {dbg_tab:1} run function gosh_loadout:internal/debug_ammo/write_t1
execute if data storage gosh_loadout:runtime {dbg_tab:2} run function gosh_loadout:internal/debug_ammo/write_t2
execute if data storage gosh_loadout:runtime {dbg_tab:3} run function gosh_loadout:internal/debug_ammo/write_t3
data remove storage gosh_loadout:work dbg_gun
function gosh_loadout:internal/debug_ammo/panel
