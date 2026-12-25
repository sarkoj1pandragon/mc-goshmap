# 先唤醒守卫，随后请求本轮增援。Enemy 对两片区共用的名额做最终判定。
data modify storage gosh_alarm:work request set value {alert_only:1b}
data modify storage gosh_alarm:work request.context set from storage gosh_alarm:runtime context
data modify storage gosh_protocol:call packet set from storage gosh_alarm:work request
function gosh_spawn:api/request_reinforce
data modify storage gosh_alarm:work response set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
execute unless data storage gosh_alarm:work response{ok:1b,zone_alerted:1b} run return 0
data modify storage gosh_alarm:work request.alert_only set value 0b
execute if data storage gosh_alarm:runtime context{scene:"s2"} run function gosh_chapter:api/query_power
execute if data storage gosh_protocol:call result{ok:1b,power_cut:1b} run data modify storage gosh_alarm:work request.power_cut set value 1b
data remove storage gosh_protocol:call result
data modify storage gosh_protocol:call packet set from storage gosh_alarm:work request
function gosh_spawn:api/request_reinforce
data modify storage gosh_alarm:state last set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
data modify storage gosh_alarm:state last.source set value "sight"
execute if score #shot gosh.al.tmp matches 1 run data modify storage gosh_alarm:state last.source set value "gun"
execute if score #shot gosh.al.tmp matches 1 run title @s actionbar {"text":"枪声暴露了你的位置","color":"red"}
execute if score #shot gosh.al.tmp matches 0 unless score #forced gosh.al.tmp matches 1 run title @s actionbar {"text":"敌人已发出警报","color":"red"}
# 触发时轻响一次。持续警戒只显示进度和灯光。
execute unless score #ring gosh.al.tmp matches 1.. run playsound minecraft:block.note_block.bit master @s ~ ~ ~ 0.22 1.15
scoreboard players set #ring gosh.al.tmp 400
scoreboard players set #latched gosh.al.tmp 1
scoreboard players set #pct gosh.al.tmp 100
scoreboard players set #mode gosh.al.tmp -1
data remove storage gosh_alarm:runtime meters
