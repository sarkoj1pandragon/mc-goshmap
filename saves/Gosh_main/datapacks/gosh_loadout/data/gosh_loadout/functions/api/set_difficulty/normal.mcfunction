data modify storage gosh_protocol:call packet set value {from:"command",difficulty:"normal"}
data remove storage gosh_protocol:call result
function gosh_loadout:api/set_difficulty
function gosh_loadout:internal/set_difficulty_feedback
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
