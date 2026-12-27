# 激活的依赖必须明确肯定答复，杜绝空返回放行。
data modify storage gosh_safehouse:runtime can_depart set value 0b
data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_check_ready
execute if data storage gosh_protocol:call result{ok:1b,status:"active",ready:1b,reason:"ok"} run data modify storage gosh_safehouse:runtime can_depart set value 1b
execute if data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"no_loadout"} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"空着手去？先到东墙挑把枪。","color":"yellow"}]
execute if data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"missing_in_inventory"} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"你选的枪没带上。拿了再走。","color":"yellow"}]
execute unless data storage gosh_protocol:call result{ok:1b,status:"active",ready:1b,reason:"ok"} unless data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"no_loadout"} unless data storage gosh_protocol:call result{ok:1b,ready:0b,reason:"missing_in_inventory"} run tellraw @s [{"text":"[车门] ","color":"gold"},{"text":"没能核对装备。回东墙检查配装后再试。","color":"red"}]
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
