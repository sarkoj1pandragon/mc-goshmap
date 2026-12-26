# Chapter 每 5 tick 发一次当前货仓访问。停用和换档仍可收尾，绝不复用普通点或增援名额。
function gosh_enemy:internal/open
execute if data storage gosh_enemy:work req{from:"gosh_chapter",action:"stop"} in minecraft:overworld run function gosh_enemy:internal/bleach/stop
execute if data storage gosh_enemy:runtime info{state:"active"} if data storage gosh_enemy:work req{from:"gosh_chapter",action:"sync"} in minecraft:overworld run function gosh_enemy:internal/bleach/sync
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
