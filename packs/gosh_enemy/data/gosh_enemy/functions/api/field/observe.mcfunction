# 以单人玩家 as/at 调用。packet.context 必须是 Spawn 当前完整现场。
function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/field/observe
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
