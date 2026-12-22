data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
function #gosh_spawn:call/enemy/reinforce
data modify storage gosh_spawn:work res set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
