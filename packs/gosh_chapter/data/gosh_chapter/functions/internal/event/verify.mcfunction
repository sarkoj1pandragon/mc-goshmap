data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call packet.card_source set from storage gosh_chapter:state run.facts.card_source
data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_interact"}
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_interact",state:"active"}] run function gosh_interact:api/verify
data modify storage gosh_chapter:work proof set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
