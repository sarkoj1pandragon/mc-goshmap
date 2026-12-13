function gosh_loadout:internal/close_sessions
data modify storage gosh_loadout:state locked set value 0b
data modify storage gosh_loadout:state tier set value 2
function gosh_loadout:internal/tier_result
