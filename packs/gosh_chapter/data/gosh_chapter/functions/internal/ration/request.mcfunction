execute if data storage gosh_chapter:work {jump_supply:1b} run function gosh_chapter:internal/call/loadout/check_ready
data modify storage gosh_protocol:call packet set value {from:"gosh_chapter",mode:"restore"}
execute if data storage gosh_chapter:work {jump_supply:1b} run data modify storage gosh_protocol:call packet.mode set value "jump"
execute if data storage gosh_chapter:work {jump_supply:1b,res:{reason:"no_loadout"}} run data modify storage gosh_protocol:call packet.no_loadout set value 1b
data remove storage gosh_chapter:work jump_supply
execute if data storage gosh_chapter:work {initial_supply:1b} run data modify storage gosh_protocol:call packet.mode set value "initial"
execute if data storage gosh_chapter:work {medkits_only:1b} run data modify storage gosh_protocol:call packet.mode set value "medkits"
data remove storage gosh_chapter:work medkits_only
execute if data storage gosh_chapter:work {retry_supply:1b} if data storage gosh_protocol:call packet{mode:"restore"} run data modify storage gosh_protocol:call packet.keep_surplus set value 1b
data remove storage gosh_chapter:work retry_supply
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_reply"}
function #gosh_chapter:call/checkpoint/restore
data modify storage gosh_chapter:work ration set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
