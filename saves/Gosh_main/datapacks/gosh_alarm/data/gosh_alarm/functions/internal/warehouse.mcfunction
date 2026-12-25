function gosh_chapter:api/query_task
data modify storage gosh_alarm:work chapter set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
# 仅供 2B 的日常判定和强制请求共用。每次用最新章节快照覆盖，开过正门不改变断电结果。
execute if data storage gosh_alarm:work chapter{power_cut:1b} run data modify storage gosh_alarm:work chapter.suppressed set value 1b
execute if data storage gosh_alarm:work chapter{stage:50} run data modify storage gosh_alarm:work chapter.suppressed set value 1b
