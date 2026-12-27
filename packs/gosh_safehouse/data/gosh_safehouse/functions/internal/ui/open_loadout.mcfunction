data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_open
execute unless data storage gosh_protocol:call result.ok run tellraw @s [{"text":"[武器架] ","color":"gold"},{"text":"暂时打不开武器架，稍后再试。","color":"red"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
