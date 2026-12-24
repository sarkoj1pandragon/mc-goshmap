# 仅供章节在重生落地、开新局或安全屋初始化时同步调用，不查询尚未提交的阶段。
data modify storage gosh_checkpoint:work request set value {}
data modify storage gosh_checkpoint:work request set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless data storage gosh_checkpoint:work request{from:"gosh_chapter",mode:"restore"} unless data storage gosh_checkpoint:work request{from:"gosh_chapter",mode:"initial"} run return 0
data modify storage gosh_checkpoint:work mode set from storage gosh_checkpoint:work request.mode
function gosh_checkpoint:internal/kit/run
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute if data storage gosh_checkpoint:work {mode:"restore"} run effect give @s minecraft:instant_health 1 10 true
tellraw @s [{"text":"[配给] ","color":"gold"},{"text":"配装和备弹已结算，急救包 × ","color":"green"},{"score":{"name":"#target","objective":"gosh.cp.tmp"},"color":"white"}]
