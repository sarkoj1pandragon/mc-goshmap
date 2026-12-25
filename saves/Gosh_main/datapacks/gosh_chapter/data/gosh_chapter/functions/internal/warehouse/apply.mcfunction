data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.action set from storage gosh_chapter:work command
data modify storage gosh_protocol:call packet.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call packet.visit set from storage gosh_chapter:state run.visits.s2.op
data modify storage gosh_protocol:call result set value {ok:0b}
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_interact",state:"active"}] run function gosh_interact:api/warehouse
data modify storage gosh_chapter:work applied set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_verified"}
