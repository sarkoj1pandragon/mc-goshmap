# 先消费旧分数，完整复核阶段、会话与锁定状态后才能变更。
scoreboard players operation #tier gosh.sh.diff = @s gosh_sh
scoreboard players reset @s gosh_sh
function gosh_safehouse:internal/check_stage
data modify storage gosh_safehouse:runtime valid_diff set value 0b
execute if score @s gosh.sh.diff matches 1 if entity @s[gamemode=creative] run data modify storage gosh_safehouse:runtime valid_diff set value 1b
execute if score @s gosh.sh.diff matches 1 if entity @e[type=minecraft:marker,tag=gosh.safehouse.diff_session,distance=..8] run data modify storage gosh_safehouse:runtime valid_diff set value 1b
execute unless data storage gosh_safehouse:runtime {stage_ok:1b} run data modify storage gosh_safehouse:runtime valid_diff set value 0b
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run data modify storage gosh_safehouse:runtime valid_diff set value 0b
execute unless score #tier gosh.sh.diff matches 1..3 run data modify storage gosh_safehouse:runtime valid_diff set value 0b
execute unless data storage gosh_safehouse:runtime {valid_diff:1b} run function gosh_safehouse:internal/ui/invalid_diff
execute if data storage gosh_safehouse:runtime {valid_diff:1b} run function gosh_safehouse:internal/ui/set_difficulty
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
