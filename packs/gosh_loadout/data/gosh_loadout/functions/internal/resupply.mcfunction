# 安全屋只能在阶段 0 补给。检查点直接调用时由其自身管理领取次数。
data modify storage gosh_loadout:runtime stage_ok set value 1b
execute if data storage gosh_loadout:work req{from:"motel_204"} run function gosh_loadout:internal/check_stage
execute unless data storage gosh_loadout:runtime {stage_ok:1b} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"stage"}
execute unless data storage gosh_loadout:runtime {stage_ok:1b} run tellraw @s {"text":"当前阶段无法使用 204 室补给桌。","color":"yellow"}
execute if data storage gosh_loadout:runtime {stage_ok:1b} run function gosh_loadout:internal/settle/init
execute if data storage gosh_loadout:runtime {stage_ok:1b} run function gosh_loadout:internal/ammo/resupply_only
function gosh_loadout:internal/settle/cleanup
