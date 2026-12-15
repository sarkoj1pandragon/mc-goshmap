# 激活的依赖必须明确肯定答复，杜绝空返回放行。
data modify storage gosh_safehouse:runtime can_depart set value 0b
data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_check_ready
execute if data storage gosh_protocol:call result{ok:1b,status:"active",ready:1b,reason:"ok"} run data modify storage gosh_safehouse:runtime can_depart set value 1b
execute if data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"no_loadout"} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"还没选武器，先到东墙整备。","color":"yellow"}]
execute if data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"missing_in_inventory"} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"武器不在身上。回去取好再上车。","color":"yellow"}]
execute unless data storage gosh_protocol:call result{ok:1b,status:"active",ready:1b,reason:"ok"} unless data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"no_loadout"} unless data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"missing_in_inventory"} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"整备校验接口异常，已取消出车。","color":"red"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
