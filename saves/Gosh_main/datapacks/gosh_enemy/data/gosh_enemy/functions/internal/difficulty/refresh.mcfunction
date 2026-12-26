# 每 5 tick 刷新缓存，只影响随后新生成的正式敌人，不追溯旧成员。
# loadout 缺失、未激活或查询失败时回退普通难度。
data modify storage gosh_enemy:runtime difficulty set value {tier:2,difficulty:"normal",hp_pct:100,speed_pct:100}
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_enemy:internal/difficulty/pcts
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
data modify storage gosh_protocol:call packet set value {query:1b}
data modify storage gosh_protocol:call result set value {ok:0b,reason:"no_tier"}
function #gosh_enemy:call/loadout/set_difficulty
data remove storage gosh_protocol:call packet
execute if data storage gosh_protocol:call result{ok:1b,tier:1} run data modify storage gosh_enemy:runtime difficulty set value {tier:1,difficulty:"easy"}
execute if data storage gosh_protocol:call result{ok:1b,tier:3} run data modify storage gosh_enemy:runtime difficulty set value {tier:3,difficulty:"hard"}
function gosh_enemy:internal/difficulty/pcts
data remove storage gosh_protocol:call result
