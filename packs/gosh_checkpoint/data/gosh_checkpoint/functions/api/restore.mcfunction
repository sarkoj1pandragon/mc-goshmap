# 保留请求来源用于提示。到站和跳关共用备弹补差，未选配装时仅补医疗。
data modify storage gosh_checkpoint:work request set value {}
data modify storage gosh_checkpoint:work request set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless data storage gosh_checkpoint:work request{from:"gosh_chapter"} run return 0
execute unless data storage gosh_checkpoint:work request{mode:"restore"} unless data storage gosh_checkpoint:work request{mode:"initial"} unless data storage gosh_checkpoint:work request{mode:"medkits"} unless data storage gosh_checkpoint:work request{mode:"jump"} unless data storage gosh_checkpoint:work request{mode:"warehouse"} run return 0
data modify storage gosh_checkpoint:work mode set from storage gosh_checkpoint:work request.mode
execute if data storage gosh_checkpoint:work request{mode:"warehouse"} run data modify storage gosh_checkpoint:work mode set value "resupply"
execute if data storage gosh_checkpoint:work request{mode:"jump"} run data modify storage gosh_checkpoint:work mode set value "resupply"
execute if data storage gosh_checkpoint:work {mode:"resupply",request:{no_loadout:1b}} run data modify storage gosh_checkpoint:work mode set value "medkits"
function gosh_checkpoint:internal/kit/run
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute if data storage gosh_checkpoint:work request{mode:"jump"} run tellraw @s [{"text":"[跳关] 已核对配给，保留当前枪械。急救包 × ","color":"green"},{"score":{"name":"#held","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_checkpoint:work request{mode:"jump"} run return 0
execute if data storage gosh_checkpoint:work {mode:"resupply"} run tellraw @s [{"text":"[货仓整备] ","color":"gold"},{"text":"已按配装补足备弹。战地急救包 × ","color":"green"},{"score":{"name":"#held","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_checkpoint:work {mode:"resupply"} run return 0
execute if data storage gosh_checkpoint:work {mode:"medkits"} run tellraw @s [{"text":"[货仓整备] ","color":"gold"},{"text":"战地急救包 × ","color":"green"},{"score":{"name":"#held","objective":"gosh.cp.tmp"},"color":"white"}]
execute if data storage gosh_checkpoint:work {mode:"medkits"} run return 0
execute if data storage gosh_checkpoint:work {mode:"restore"} run effect give @s minecraft:instant_health 1 10 true
tellraw @s [{"text":"[配给] ","color":"gold"},{"text":"配装和备弹已结算，急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
