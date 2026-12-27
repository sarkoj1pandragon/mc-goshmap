# 只续接本局已确认的撤离。存档重载后从剩余时间继续，不重放车声。
execute store result score #ep_run gosh.ch.tmp run data get storage gosh_chapter:state pending.run_id
execute store result score #ep_current gosh.ch.tmp run data get storage gosh_chapter:state run.id
execute unless data storage gosh_chapter:state {debug:0b,run:{started:1b,scene:"s2",chapter_stage:50,settled:1b}} run function gosh_chapter:internal/epilogue/clear
execute unless score #ep_run gosh.ch.tmp = #ep_current gosh.ch.tmp run function gosh_chapter:internal/epilogue/clear
execute unless data storage gosh_chapter:state pending{kind:"epilogue"} run return 0
execute if entity @s[nbt={Health:0f}] run return 0
execute store result score #ep_time gosh.ch.tmp run data get storage gosh_chapter:state pending.elapsed
scoreboard players add #ep_time gosh.ch.tmp 1
execute store result storage gosh_chapter:state pending.elapsed int 1 run scoreboard players get #ep_time gosh.ch.tmp
execute if score #ep_time gosh.ch.tmp matches ..59 run return 0
# 先让皮卡声在原地播完。落地前重新压黑，兼容中途重登丢失客户端标题的情况。
execute if data storage gosh_chapter:state pending{step:"pickup"} in minecraft:overworld run function gosh_chapter:internal/epilogue/land
execute if score #ep_time gosh.ch.tmp matches ..79 run return 0
execute if data storage gosh_chapter:state pending{step:"onsite"} run tellraw @s {"text":"旅馆结算室暂不可用，已在原地完成结算。","color":"yellow"}
function gosh_chapter:internal/epilogue/clear
title @s clear
title @s times 10 80 20
title @s subtitle {"text":"账本已送达 · 成功撤离","color":"aqua"}
title @s title {"text":"第一章 红沙账本 · 完","color":"gold","bold":true}
function gosh_chapter:internal/stats/show
