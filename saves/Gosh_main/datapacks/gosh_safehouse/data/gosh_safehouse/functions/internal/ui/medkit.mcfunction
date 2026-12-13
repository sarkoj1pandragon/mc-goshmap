data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:checkpoint_safehouse_medkit
execute unless data storage gosh_protocol:call result.ok run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"医疗补给接口异常。","color":"red"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
