data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_service"}
data modify storage gosh_protocol:call result.missing set value []
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run data modify storage gosh_protocol:call result.missing append value "enemy_s1"
execute if data storage gosh_chapter:work {missing_safehouse:1b} run data modify storage gosh_protocol:call result.missing append value "safehouse"
execute if data storage gosh_chapter:work {missing_loadout:1b} run data modify storage gosh_protocol:call result.missing append value "loadout"
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"暂不出车，缺少正式服务：","color":"gray"}]
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 场景 1 正式关卡服务（gosh_enemy / s1）","color":"gray"}]
execute if data storage gosh_chapter:work {missing_safehouse:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 安全屋服务（gosh_safehouse）","color":"gray"}]
execute if data storage gosh_chapter:work {missing_loadout:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 整备服务（gosh_loadout）","color":"gray"}]