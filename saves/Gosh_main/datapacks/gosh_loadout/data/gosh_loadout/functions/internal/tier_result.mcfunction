data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.tier set from storage gosh_loadout:state tier
execute if data storage gosh_loadout:state {tier:1} run data modify storage gosh_protocol:call result.difficulty set value "easy"
execute if data storage gosh_loadout:state {tier:2} run data modify storage gosh_protocol:call result.difficulty set value "normal"
execute if data storage gosh_loadout:state {tier:3} run data modify storage gosh_protocol:call result.difficulty set value "hard"
data modify storage gosh_protocol:call result.locked set from storage gosh_loadout:state locked
