data remove storage gosh_safehouse:work req
data modify storage gosh_safehouse:work req set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
function gosh_safehouse:internal/close_difficulty
data remove storage gosh_safehouse:work req
data modify storage gosh_protocol:call result set value {ok:1b}
