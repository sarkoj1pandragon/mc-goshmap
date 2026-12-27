function gosh_safehouse:internal/check_stage
execute unless data storage gosh_safehouse:runtime {stage_ok:1b} run tellraw @s [{"text":"[补给桌] ","color":"gold"},{"text":"出发后不能再从 204 室领补给。","color":"yellow"}]
execute if data storage gosh_safehouse:runtime {stage_ok:1b} run function gosh_safehouse:internal/ui/supply_request
