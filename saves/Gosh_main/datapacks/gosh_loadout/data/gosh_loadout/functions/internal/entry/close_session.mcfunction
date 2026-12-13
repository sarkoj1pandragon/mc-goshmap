data remove storage gosh_loadout:work req
data modify storage gosh_loadout:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
function gosh_loadout:internal/close_session
data remove storage gosh_loadout:work req
data modify storage gosh_protocol:call result set value {ok:1b}
