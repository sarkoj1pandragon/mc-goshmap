data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_service"}
data modify storage gosh_protocol:call result.missing set value []
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run data modify storage gosh_protocol:call result.missing append value "gosh_enemy"
execute if data storage gosh_chapter:work {missing_safehouse:1b} run data modify storage gosh_protocol:call result.missing append value "safehouse"
execute if data storage gosh_chapter:work {missing_loadout:1b} run data modify storage gosh_protocol:call result.missing append value "loadout"
tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"暂时不能出发。请检查以下功能包。","color":"gray"}]
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 敌人（gosh_enemy）","color":"gray"}]
execute if data storage gosh_chapter:work {missing_safehouse:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 安全屋（gosh_safehouse）","color":"gray"}]
execute if data storage gosh_chapter:work {missing_loadout:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"- 整备（gosh_loadout）","color":"gray"}]
execute if data storage gosh_chapter:work missing_spawn run data modify storage gosh_protocol:call result.missing append value "gosh_spawn"
execute if data storage gosh_chapter:work missing_spawn run tellraw @s {"text":"- 刷怪（gosh_spawn）","color":"gray"}
