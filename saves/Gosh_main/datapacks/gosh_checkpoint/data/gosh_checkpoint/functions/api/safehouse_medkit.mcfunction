data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless data storage gosh_protocol:call packet{from:"motel_204"} run return 0
data remove storage gosh_protocol:call packet
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_checkpoint:internal/stage
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] unless data storage gosh_checkpoint:work stage{ok:1b,stage:0} unless data storage gosh_checkpoint:work stage{ok:0b,reason:"not_started"} run return 0
data modify storage gosh_checkpoint:work mode set value "medkits"
function gosh_checkpoint:internal/kit/run
execute if data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[补给桌] ","color":"gold"},{"text":"战地急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s {"text":"[补给桌] 未能补发急救包，请检查背包空位和整备服务。","color":"yellow"}
