function gosh_loadout:internal/check_stage
execute if data storage gosh_loadout:runtime field_equip run data modify storage gosh_loadout:runtime stage_ok set value 1b
execute unless data storage gosh_loadout:runtime {stage_ok:1b} run tellraw @s {"text":"当前章节阶段无法整备。","color":"red"}
execute unless data storage gosh_loadout:runtime {stage_ok:1b} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"stage"}
execute if data storage gosh_loadout:runtime {stage_ok:1b} run function gosh_loadout:internal/session
