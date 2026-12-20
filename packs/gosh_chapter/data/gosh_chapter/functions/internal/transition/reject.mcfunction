execute if data storage gosh_chapter:work config_error run data modify storage gosh_protocol:call result set from storage gosh_chapter:work config_error
execute if data storage gosh_chapter:work config_error run tellraw @s [{"text":"[章节] 刷新配置预检失败，已取消出车。","color":"red"},{"nbt":"config_error.reason","storage":"gosh_chapter:work"},{"text":" "},{"nbt":"config_error.errors[0]","storage":"gosh_chapter:work"}]
execute if data storage gosh_chapter:work config_error run return 0
execute if data storage gosh_chapter:work missing_spawn run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work missing_spawn run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_ready"}
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run return 0
execute if data storage gosh_chapter:work {missing_safehouse:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_safehouse:1b} run return 0
execute if data storage gosh_chapter:work {missing_loadout:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_loadout:1b} run return 0
execute if data storage gosh_chapter:work {loadout_not_ready:1b} run function gosh_chapter:internal/transition/report_not_ready
