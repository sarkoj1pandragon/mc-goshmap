data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.tier set from storage gosh_loadout:state tier
data modify storage gosh_protocol:call result.locked set from storage gosh_loadout:state locked
