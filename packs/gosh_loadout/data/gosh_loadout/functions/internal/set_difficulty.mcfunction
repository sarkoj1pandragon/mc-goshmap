# 补给难度统一接口：供起始小屋 gosh_hub 难度控制及调试命令调用。
# 支持 {query:1b}、{difficulty:"peaceful"|"easy"|"normal"|"hard"}、{difficulty:0|1|2|3}、{tier:1|2|3}，可选 {force:1b} 忽略锁定/阶段守卫。
execute if data storage gosh_loadout:work req{query:1b} run function gosh_loadout:internal/tier_result
execute unless data storage gosh_loadout:work req{query:1b} run function gosh_loadout:internal/change_tier
