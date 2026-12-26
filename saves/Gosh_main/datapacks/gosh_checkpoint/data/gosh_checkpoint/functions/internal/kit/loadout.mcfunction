# 未选配装时跳关只补医疗包，沿用 plan 的空间预检结果。
execute if data storage gosh_checkpoint:work {mode:"jump",request:{no_loadout:1b}} run return 0
data modify storage gosh_protocol:call packet set value {from:"gosh_checkpoint",silent:1b}
execute if data storage gosh_checkpoint:work {mode:"restore",request:{keep_surplus:1b}} run data modify storage gosh_protocol:call packet.keep_surplus set value 1b
execute if score #reserve gosh.cp.tmp matches 1 run data modify storage gosh_protocol:call packet.reserve_slot set value 1b
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
execute if data storage gosh_checkpoint:work {mode:"box"} run function #gosh_checkpoint:call/loadout/resupply
execute if data storage gosh_checkpoint:work {mode:"jump"} run function #gosh_checkpoint:call/loadout/resupply
execute unless data storage gosh_checkpoint:work {mode:"box"} unless data storage gosh_checkpoint:work {mode:"jump"} run function #gosh_checkpoint:call/loadout/restore_loadout
data remove storage gosh_protocol:call packet
