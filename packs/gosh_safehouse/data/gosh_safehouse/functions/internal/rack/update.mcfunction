data remove storage gosh_safehouse:work rack
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/rack/request
function gosh_safehouse:internal/rack/display
data remove storage gosh_safehouse:work rack
data remove storage gosh_safehouse:runtime need_refresh_rack
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
