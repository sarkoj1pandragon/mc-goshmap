data modify storage gosh_protocol:call result set value {ok:1b,stage:0,card_eligible:0b,card_verified:0b,passage_open:0b,ledger_verified:0b}
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
execute if data storage gosh_chapter:state run.facts.card_eligible run data modify storage gosh_protocol:call result.card_eligible set from storage gosh_chapter:state run.facts.card_eligible
execute if data storage gosh_chapter:state run.facts.card_verified run data modify storage gosh_protocol:call result.card_verified set from storage gosh_chapter:state run.facts.card_verified
execute if data storage gosh_chapter:state run.facts.passage_open run data modify storage gosh_protocol:call result.passage_open set from storage gosh_chapter:state run.facts.passage_open
execute if data storage gosh_chapter:state run.facts.ledger_verified run data modify storage gosh_protocol:call result.ledger_verified set from storage gosh_chapter:state run.facts.ledger_verified
