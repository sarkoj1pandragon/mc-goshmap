function gosh_loadout:internal/check_stage
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_tier"}
execute unless data storage gosh_loadout:runtime {stage_ok:1b} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"stage"}
execute if data storage gosh_loadout:state {locked:1b} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"locked"}
execute if data storage gosh_loadout:runtime {stage_ok:1b} if data storage gosh_loadout:state {locked:0b} if data storage gosh_loadout:work req{tier:1} run function gosh_loadout:internal/apply_tier
execute if data storage gosh_loadout:runtime {stage_ok:1b} if data storage gosh_loadout:state {locked:0b} if data storage gosh_loadout:work req{tier:2} run function gosh_loadout:internal/apply_tier
execute if data storage gosh_loadout:runtime {stage_ok:1b} if data storage gosh_loadout:state {locked:0b} if data storage gosh_loadout:work req{tier:3} run function gosh_loadout:internal/apply_tier
