execute unless entity @s[type=minecraft:player] run return 0
execute if data storage gosh_chapter:state pending{kind:"epilogue"} run function gosh_chapter:internal/epilogue/tick
execute if data storage gosh_chapter:state pending{kind:"epilogue"} run return 0
execute unless data storage gosh_chapter:state run{started:1b} run return 0
# 死亡会清除药水效果。原版重生、死亡菜单和旧局续玩共用此检查，不依赖配给是否成功。
execute unless predicate gosh_chapter:has_saturation if data storage gosh_chapter:state {debug:0b,run:{settled:0b}} run function gosh_chapter:internal/saturation/give
# 老存档第一次加载时补齐手册和当前阶段重生点。转场中的落点由抵达逻辑负责。
execute unless data storage gosh_chapter:state pending if data storage gosh_chapter:state run{ration_wait:1b} run function gosh_chapter:internal/ration/resume
execute if data storage gosh_chapter:state run{ration_wait:1b} run return 0
execute unless data storage gosh_chapter:state {debug:1b} run function gosh_chapter:internal/book/owner
execute unless data storage gosh_chapter:state run{started:1b} run return 0
execute unless data storage gosh_chapter:state pending unless data storage gosh_chapter:state {debug:1b} unless data storage gosh_chapter:state run{chapter_stage:0} run function gosh_chapter:internal/spawn/tick
execute unless data storage gosh_chapter:state pending run return 0
execute unless data storage gosh_chapter:state pending{kind:"depart"} run return 0
scoreboard players add @s gosh.ch.death 0
execute store result score #death gosh.ch.tmp run scoreboard players get @s gosh.ch.death
execute store result score #death_base gosh.ch.tmp run data get storage gosh_chapter:state pending.death
execute if data storage gosh_chapter:state pending{step:"countdown"} if score #death gosh.ch.tmp > #death_base gosh.ch.tmp run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"出车已取消。","color":"gray"}]
execute if data storage gosh_chapter:state pending{step:"countdown"} if score #death gosh.ch.tmp > #death_base gosh.ch.tmp run function gosh_chapter:internal/transition/cancel_countdown
execute if data storage gosh_chapter:state pending{step:"countdown"} if score #death gosh.ch.tmp > #death_base gosh.ch.tmp run return 0
execute if data storage gosh_chapter:state pending{step:"countdown"} run function gosh_chapter:internal/transition/countdown
execute if data storage gosh_chapter:state pending{step:"teleport_sent"} run function gosh_chapter:internal/transition/arrive
execute unless data storage gosh_chapter:state pending run return 0
execute unless data storage gosh_chapter:state pending{step:"arrived"} unless data storage gosh_chapter:state pending{step:"begin_round"} unless data storage gosh_chapter:state pending{step:"locked"} unless data storage gosh_chapter:state pending{step:"closed"} run return 0
function gosh_chapter:internal/transition/apply
