data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
function #gosh_checkpoint:call/chapter/query_stage
data modify storage gosh_checkpoint:work stage set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"wrong_stage"}
