data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:checkpoint_safehouse_medkit
execute unless data storage gosh_protocol:call result.ok run tellraw @s [{"text":"[补给桌] ","color":"gold"},{"text":"没领到急救包，稍后再试。","color":"red"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
