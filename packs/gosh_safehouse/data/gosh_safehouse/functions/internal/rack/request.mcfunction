data modify storage gosh_protocol:call packet set value {}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_provide_rack
execute if data storage gosh_protocol:call result{ok:1b} run data modify storage gosh_safehouse:work rack set from storage gosh_protocol:call result.rack
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
