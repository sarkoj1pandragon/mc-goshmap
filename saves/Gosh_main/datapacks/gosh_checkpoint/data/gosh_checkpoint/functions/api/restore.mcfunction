# medkits 仅按难度补差，与 204 室补给桌共用背包检查。
data modify storage gosh_checkpoint:work request set value {}
data modify storage gosh_checkpoint:work request set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless data storage gosh_checkpoint:work request{from:"gosh_chapter"} run return 0
execute unless data storage gosh_checkpoint:work request{mode:"restore"} unless data storage gosh_checkpoint:work request{mode:"initial"} unless data storage gosh_checkpoint:work request{mode:"medkits"} unless data storage gosh_checkpoint:work request{mode:"jump"} run return 0
data modify storage gosh_checkpoint:work mode set from storage gosh_checkpoint:work request.mode
function gosh_checkpoint:internal/kit/run
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute if data storage gosh_checkpoint:work {mode:"jump"} run tellraw @s [{"text":"[跳关] 已核对配给，保留当前枪械。急救包 × ","color":"green"},{"score":{"name":"#held","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_checkpoint:work {mode:"jump"} run return 0
execute if data storage gosh_checkpoint:work {mode:"medkits"} run tellraw @s [{"text":"[货仓整备] ","color":"gold"},{"text":"战地急救包 × ","color":"green"},{"score":{"name":"#held","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_checkpoint:work {mode:"medkits"} run return 0
execute if data storage gosh_checkpoint:work {mode:"restore"} run effect give @s minecraft:instant_health 1 10 true
tellraw @s [{"text":"[配给] ","color":"gold"},{"text":"配装和备弹已结算，急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
