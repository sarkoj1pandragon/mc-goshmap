data modify storage gosh_protocol:call result set value {ok:1b,stage:0,card_eligible:0b,card_verified:0b,passage_open:0b,ledger_verified:0b}
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
# 仅向无线电提供当前片区的完整凭据，供两个只读查询排除退场中的上一轮。
execute if data storage gosh_protocol:call packet{from:"gosh_radio"} if data storage gosh_chapter:state run.spawn.zone_epoch run data modify storage gosh_protocol:call result.radio_context set from storage gosh_chapter:state run.spawn
execute if data storage gosh_protocol:call packet{from:"gosh_radio"} if data storage gosh_chapter:state pending{kind:"epilogue"} run data modify storage gosh_protocol:call result.epilogue set value 1b
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call result.card_source set from storage gosh_chapter:state run.facts.card_source
execute if data storage gosh_chapter:state run{scene:"s1"} run data modify storage gosh_protocol:call result.visit set from storage gosh_chapter:state run.visits.s1.op
execute if data storage gosh_chapter:state run{scene:"s2"} run data modify storage gosh_protocol:call result.visit set from storage gosh_chapter:state run.visits.s2.op
execute if data storage gosh_chapter:state run.facts{escaped:1b} run data modify storage gosh_protocol:call result.escaped set value 1b
execute if data storage gosh_chapter:runtime info{state:"active"} if data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} unless data storage gosh_chapter:state pending unless data storage gosh_chapter:state run{ration_wait:1b} run data modify storage gosh_protocol:call result.playable set value 1b
execute if data storage gosh_chapter:state run.facts.card_eligible run data modify storage gosh_protocol:call result.card_eligible set from storage gosh_chapter:state run.facts.card_eligible
execute if data storage gosh_chapter:state run.facts.card_verified run data modify storage gosh_protocol:call result.card_verified set from storage gosh_chapter:state run.facts.card_verified
execute if data storage gosh_chapter:state run.facts.passage_open run data modify storage gosh_protocol:call result.passage_open set from storage gosh_chapter:state run.facts.passage_open
execute if data storage gosh_chapter:state run.facts.ledger_verified run data modify storage gosh_protocol:call result.ledger_verified set from storage gosh_chapter:state run.facts.ledger_verified
execute if data storage gosh_chapter:state run{scene:"s2"} run data modify storage gosh_protocol:call result.scene set value "s2"
execute if data storage gosh_chapter:state run{settled:1b} run data modify storage gosh_protocol:call result.settled set value 1b
execute if data storage gosh_chapter:state run{safe:1b} run data modify storage gosh_protocol:call result.safe set value 1b
execute if data storage gosh_chapter:state run.facts{power_cut:1b} run data modify storage gosh_protocol:call result.power_cut set value 1b
execute if data storage gosh_chapter:state run.facts.warehouse run data modify storage gosh_protocol:call result.warehouse set from storage gosh_chapter:state run.facts.warehouse
execute if data storage gosh_chapter:state run.facts.bleach_doors run data modify storage gosh_protocol:call result.bleach_doors set from storage gosh_chapter:state run.facts.bleach_doors
