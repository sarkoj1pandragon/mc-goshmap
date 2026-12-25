# 正式单人存档。只有同步执行期间才使用公共调用槽。
data remove storage gosh_protocol:call result
function gosh_spawn:api/observe_zone
data modify storage gosh_alarm:work zone set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
execute if data storage gosh_alarm:work zone.context{scene:"s2",zone:"2b"} run function gosh_alarm:internal/warehouse
# 在采样、延迟倒计时和派兵之前走 idle，清除上个片区的暴露、红条和灯光。
execute if data storage gosh_alarm:work zone.context{scene:"s2",zone:"2b"} if data storage gosh_alarm:work chapter.suppressed run data modify storage gosh_alarm:work zone.ok set value 0b
execute unless data storage gosh_alarm:work zone{ok:1b} run function gosh_alarm:internal/idle
execute unless data storage gosh_alarm:work zone{ok:1b} run return 0
execute store success score #changed gosh.al.tmp run data modify storage gosh_alarm:runtime context set from storage gosh_alarm:work zone.context
execute if score #changed gosh.al.tmp matches 1 run function gosh_alarm:internal/reset
scoreboard players set #shot gosh.al.tmp 0
execute if data storage gosh_alarm:work zone{inside:1b} run function gosh_alarm:internal/gun/tick
execute unless data storage gosh_alarm:work zone{inside:1b} run data remove storage gosh_alarm:runtime gun
scoreboard players set #peak gosh.al.tmp 0
execute if score #delay gosh.al.tmp matches 1.. run function gosh_alarm:internal/pending
execute if data storage gosh_alarm:work zone{inside:1b} if score #ring gosh.al.tmp matches 0 unless score #delay gosh.al.tmp matches 1.. run function gosh_alarm:internal/observe
execute unless data storage gosh_alarm:work zone{inside:1b} run data remove storage gosh_alarm:runtime meters
execute if score #ring gosh.al.tmp matches 1.. run function gosh_alarm:internal/ringing
execute if score #ring gosh.al.tmp matches 0 run function gosh_alarm:internal/display
