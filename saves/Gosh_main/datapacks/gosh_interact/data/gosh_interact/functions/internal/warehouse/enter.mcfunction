function gosh_interact:internal/warehouse/clear
data modify storage gosh_interact:state session set from storage gosh_interact:work session
# 等 player 清理上个阶段的失效卡后再统一核验本次访问的任务物品。
data remove storage gosh_interact:state restored
execute if data storage gosh_interact:work task{stage:30} run tellraw @s {"text":"西翼配电箱可断电。西门可潜入，正门开闸会报警。","color":"aqua"}
scoreboard players set #slow gosh.it.tmp 40
