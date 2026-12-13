execute unless data storage gosh_loadout:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_loadout:runtime dbg_tab run data modify storage gosh_loadout:runtime dbg_tab set from storage gosh_loadout:state tier
data modify storage gosh_protocol:call packet set value {from:"debug_ammo",force:1b}
data modify storage gosh_protocol:call packet.tier set from storage gosh_loadout:runtime dbg_tab
data remove storage gosh_protocol:call result
function gosh_loadout:api/set_difficulty
function gosh_loadout:internal/set_difficulty_feedback
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
function gosh_loadout:internal/debug_ammo/panel
