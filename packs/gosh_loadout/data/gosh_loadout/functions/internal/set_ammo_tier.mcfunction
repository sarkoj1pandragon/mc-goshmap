# 简报桌先查询锁定状态。实际变更还要通过阶段守卫。
execute if data storage gosh_loadout:work req{query:1b} run function gosh_loadout:internal/tier_result
execute unless data storage gosh_loadout:work req{query:1b} run function gosh_loadout:internal/change_tier
