data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_ready"}
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_enemy_s1:1b} run return 0
execute if data storage gosh_chapter:work {missing_safehouse:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_safehouse:1b} run return 0
execute if data storage gosh_chapter:work {missing_loadout:1b} run function gosh_chapter:internal/transition/report_missing
execute if data storage gosh_chapter:work {missing_loadout:1b} run return 0
execute if data storage gosh_chapter:work {loadout_not_ready:1b} run function gosh_chapter:internal/transition/report_not_ready