data remove storage gosh_loadout:work next_tier
# 统一映射：peaceful(0)/easy(1) -> 1(充裕)，normal(2) -> 2(标准)，hard(3) -> 3(紧凑)
execute if data storage gosh_loadout:work req{tier:1} run data modify storage gosh_loadout:work next_tier set value 1
execute if data storage gosh_loadout:work req{tier:2} run data modify storage gosh_loadout:work next_tier set value 2
execute if data storage gosh_loadout:work req{tier:3} run data modify storage gosh_loadout:work next_tier set value 3
execute if data storage gosh_loadout:work req{difficulty:"peaceful"} run data modify storage gosh_loadout:work next_tier set value 1
execute if data storage gosh_loadout:work req{difficulty:"easy"} run data modify storage gosh_loadout:work next_tier set value 1
execute if data storage gosh_loadout:work req{difficulty:"normal"} run data modify storage gosh_loadout:work next_tier set value 2
execute if data storage gosh_loadout:work req{difficulty:"hard"} run data modify storage gosh_loadout:work next_tier set value 3
execute if data storage gosh_loadout:work req{difficulty:0} run data modify storage gosh_loadout:work next_tier set value 1
execute if data storage gosh_loadout:work req{difficulty:1} run data modify storage gosh_loadout:work next_tier set value 1
execute if data storage gosh_loadout:work req{difficulty:2} run data modify storage gosh_loadout:work next_tier set value 2
execute if data storage gosh_loadout:work req{difficulty:3} run data modify storage gosh_loadout:work next_tier set value 3
function gosh_loadout:internal/check_stage
# 默认校验参数、阶段与锁定状态；传入 {force:1b} 时跳过阶段与锁定守卫。
data modify storage gosh_loadout:work can_set set value 0b
execute if data storage gosh_loadout:work next_tier if data storage gosh_loadout:work req{force:1b} run data modify storage gosh_loadout:work can_set set value 1b
execute if data storage gosh_loadout:work next_tier if data storage gosh_loadout:runtime {stage_ok:1b} if data storage gosh_loadout:state {locked:0b} run data modify storage gosh_loadout:work can_set set value 1b
execute if data storage gosh_loadout:work {can_set:1b} run function gosh_loadout:internal/apply_tier
execute if data storage gosh_loadout:work {can_set:0b} run function gosh_loadout:internal/tier_reject
data remove storage gosh_loadout:work next_tier
data remove storage gosh_loadout:work can_set
