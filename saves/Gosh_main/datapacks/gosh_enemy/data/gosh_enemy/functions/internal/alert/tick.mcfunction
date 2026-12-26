# Alarm 可能在本刻先执行。触发当刻不扣时间，正常目击和追击也不会重发警报。
execute if score #alarmAt gosh.en.tmp = #eyeNow gosh.en.tmp run return 0
execute if score #contact gosh.en.tmp matches 1 run function gosh_enemy:internal/alert/combat
execute if score #contact gosh.en.tmp matches 1 run return 0

execute store result score #alertLeft gosh.en.tmp run data get storage gosh_enemy:state field.alert.remaining
scoreboard players remove #alertLeft gosh.en.tmp 1
execute if score #alertLeft gosh.en.tmp matches 1.. store result storage gosh_enemy:state field.alert.remaining int 1 run scoreboard players get #alertLeft gosh.en.tmp
execute if score #alertLeft gosh.en.tmp matches 1.. run return 0
# 战斗到期才开始搜索。搜索到期删除整个计时，恢复常态。
execute if data storage gosh_enemy:state field.alert{phase:"search"} run data remove storage gosh_enemy:state field.alert
execute if data storage gosh_enemy:state field.alert{phase:"combat"} run data modify storage gosh_enemy:state field.alert set value {phase:"search",remaining:300}
