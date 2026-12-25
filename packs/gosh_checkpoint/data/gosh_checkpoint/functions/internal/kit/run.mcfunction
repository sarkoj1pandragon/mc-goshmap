# 先计算医疗差额，再让整备在同一笔空间预检中为急救包保留必要的格子。
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_checkpoint:runtime info{state:"active"} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
data modify storage gosh_protocol:call result.reason set value "invalid_player"
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
data modify storage gosh_protocol:call packet set value {query:1b}
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_tier"}
function #gosh_checkpoint:call/loadout/set_difficulty
data remove storage gosh_protocol:call packet
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
scoreboard players set #target gosh.cp.tmp 0
execute if data storage gosh_protocol:call result{tier:1} run scoreboard players set #target gosh.cp.tmp 4
execute if data storage gosh_protocol:call result{tier:2} run scoreboard players set #target gosh.cp.tmp 2
execute if data storage gosh_protocol:call result{tier:3} run scoreboard players set #target gosh.cp.tmp 1
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_tier"}
execute if score #target gosh.cp.tmp matches 0 run return 0
function gosh_checkpoint:internal/kit/plan
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute unless data storage gosh_checkpoint:work {mode:"medkits"} run function gosh_checkpoint:internal/kit/loadout
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute if data storage gosh_checkpoint:work {mode:"box"} run function gosh_checkpoint:internal/box/treat
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
execute unless score #delta gosh.cp.tmp matches 0 run function #gosh_checkpoint:items
execute unless score #held gosh.cp.tmp = #target gosh.cp.tmp run data modify storage gosh_protocol:call result set value {ok:0b,reason:"kit_verification_failed"}
execute if data storage gosh_protocol:call result{ok:1b} store result storage gosh_protocol:call result.medkits int 1 run scoreboard players get #held gosh.cp.tmp
