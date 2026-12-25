# 只重试尚未召唤的入口失败。先消费候选，成功或其他错误立即停止。
execute unless data storage gosh_enemy:work {fail:"blocked_entrance"} unless data storage gosh_enemy:work {fail:"unloaded"} run return 0
execute unless data storage gosh_enemy:work fallback_doors[0].id run return 0
execute unless data storage gosh_enemy:work fallback_doors[0].pos[2] run return 0
data modify storage gosh_enemy:work member.entrance_id set from storage gosh_enemy:work fallback_doors[0].id
data modify storage gosh_enemy:work unit.pos set from storage gosh_enemy:work fallback_doors[0].pos
data modify storage gosh_enemy:work unit.rot set value [0f,0f]
data modify storage gosh_enemy:work unit.rot set from storage gosh_enemy:work fallback_doors[0].rot
data remove storage gosh_enemy:work fallback_doors[0]
function gosh_enemy:internal/spawn/attempt
execute if data storage gosh_enemy:work fail if data storage gosh_enemy:work fallback_doors[0] run function gosh_enemy:internal/wave/retry_door
