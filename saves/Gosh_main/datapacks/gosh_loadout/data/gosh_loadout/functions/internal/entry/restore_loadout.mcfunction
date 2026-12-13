data remove storage gosh_loadout:work req
data modify storage gosh_loadout:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
function gosh_loadout:internal/restore_loadout
data remove storage gosh_loadout:work req
