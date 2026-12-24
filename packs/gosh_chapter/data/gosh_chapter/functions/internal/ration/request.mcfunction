data modify storage gosh_protocol:call packet set value {from:"gosh_chapter",mode:"restore"}
execute if data storage gosh_chapter:work {initial_supply:1b} run data modify storage gosh_protocol:call packet.mode set value "initial"
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
function #gosh_chapter:call/checkpoint/restore
data modify storage gosh_chapter:work ration set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
