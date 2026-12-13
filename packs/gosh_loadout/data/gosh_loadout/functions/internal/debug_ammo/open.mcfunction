function gosh_loadout:internal/ammo/ensure_quotas
execute unless data storage gosh_loadout:runtime dbg_tab run data modify storage gosh_loadout:runtime dbg_tab set from storage gosh_loadout:state tier
execute unless data storage gosh_loadout:runtime dbg_tab run data modify storage gosh_loadout:runtime dbg_tab set value 2
function gosh_loadout:internal/debug_ammo/panel
