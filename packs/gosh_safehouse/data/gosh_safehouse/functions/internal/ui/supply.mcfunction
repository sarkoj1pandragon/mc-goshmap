function gosh_safehouse:internal/check_stage
execute unless data storage gosh_safehouse:runtime {stage_ok:1b} run tellraw @s [{"text":"[无线电 | 线人] ","color":"gold"},{"text":"当前章节阶段无法使用 204 室补给桌。","color":"yellow"}]
execute if data storage gosh_safehouse:runtime {stage_ok:1b} run function gosh_safehouse:internal/ui/supply_request
