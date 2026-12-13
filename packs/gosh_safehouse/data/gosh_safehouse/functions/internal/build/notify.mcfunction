data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
function gosh_safehouse:api/refresh_rack
data modify storage gosh_protocol:call packet set value {scene:"motel_204",schema_version:4}
data remove storage gosh_protocol:call result
function #gosh_safehouse:on_build
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
