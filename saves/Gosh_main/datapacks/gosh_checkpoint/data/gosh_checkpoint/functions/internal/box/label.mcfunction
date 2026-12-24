# 轮询时避开已存在的请求，原样恢复调用方可能还在读取的回执。
execute if data storage gosh_protocol:call packet run return 0
data remove storage gosh_checkpoint:work previous_result
data modify storage gosh_checkpoint:work previous_result set from storage gosh_protocol:call result
function gosh_checkpoint:internal/box/available
execute if data storage gosh_protocol:call result{ok:1b} run data modify entity @e[type=minecraft:text_display,tag=gosh.cp.label,distance=..2,limit=1] text set value '[{"text":"✚ ","color":"red","bold":true},{"text":"治疗与补给 ","color":"white"},{"text":"右键","color":"gold"}]'
execute if data storage gosh_protocol:call result{reason:"used"} run data modify entity @e[type=minecraft:text_display,tag=gosh.cp.label,distance=..2,limit=1] text set value '{"text":"战地补给 · 已领取","color":"gray"}'
execute if data storage gosh_protocol:call result{reason:"closed"} run data modify entity @e[type=minecraft:text_display,tag=gosh.cp.label,distance=..2,limit=1] text set value '{"text":"战地补给 · 已关闭","color":"gray"}'
execute if data storage gosh_protocol:call result{reason:"wrong_stage"} run data modify entity @e[type=minecraft:text_display,tag=gosh.cp.label,distance=..2,limit=1] text set value '{"text":"战地补给 · 未开放","color":"dark_gray"}'
data remove storage gosh_protocol:call result
data modify storage gosh_protocol:call result set from storage gosh_checkpoint:work previous_result
data remove storage gosh_checkpoint:work previous_result
