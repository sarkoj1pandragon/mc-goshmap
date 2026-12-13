scoreboard players set #diff_ok gosh.hub.tmp 1
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
data remove storage gosh_protocol:call result
execute if score #req_diff gosh.hub.tmp matches 0 run data modify storage gosh_protocol:call packet set value {from:"gosh_hub",difficulty:"peaceful"}
execute if score #req_diff gosh.hub.tmp matches 1 run data modify storage gosh_protocol:call packet set value {from:"gosh_hub",difficulty:"easy"}
execute if score #req_diff gosh.hub.tmp matches 2 run data modify storage gosh_protocol:call packet set value {from:"gosh_hub",difficulty:"normal"}
execute if score #req_diff gosh.hub.tmp matches 3 run data modify storage gosh_protocol:call packet set value {from:"gosh_hub",difficulty:"hard"}
function #gosh_hub:loadout_set_difficulty
execute if data storage gosh_protocol:call result{ok:0b} run scoreboard players set #diff_ok gosh.hub.tmp 0
execute unless score #diff_silent gosh.hub.tmp matches 1 if data storage gosh_protocol:call result{ok:0b,reason:"locked"} run tellraw @s {"text":"出击后难度已锁定，重置章节后才可修改。","color":"yellow"}
execute unless score #diff_silent gosh.hub.tmp matches 1 if data storage gosh_protocol:call result{ok:0b} unless data storage gosh_protocol:call result{reason:"locked"} run tellraw @s {"text":"当前阶段无法修改补给难度。","color":"yellow"}
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
