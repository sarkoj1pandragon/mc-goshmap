function gosh_loadout:internal/tier_result
data modify storage gosh_protocol:call result.ok set value 0b
data modify storage gosh_protocol:call result.reason set value "stage"
execute if data storage gosh_loadout:state {locked:1b} run data modify storage gosh_protocol:call result.reason set value "locked"
execute unless data storage gosh_loadout:work next_tier run data modify storage gosh_protocol:call result.reason set value "invalid_difficulty"
