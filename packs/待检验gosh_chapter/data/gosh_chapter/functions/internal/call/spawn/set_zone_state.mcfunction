data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
function #gosh_chapter:call/spawn/set_zone_state
data modify storage gosh_chapter:work res set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
