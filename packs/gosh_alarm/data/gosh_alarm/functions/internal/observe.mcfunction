data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_alarm:runtime context
function gosh_enemy:api/field/observe
data modify storage gosh_alarm:work eye set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
execute unless data storage gosh_alarm:work eye{ok:1b} run data remove storage gosh_alarm:runtime meters
execute unless data storage gosh_alarm:work eye{ok:1b} run return 0
data modify storage gosh_alarm:work next set value []
execute if data storage gosh_alarm:work eye.observers[0] run function gosh_alarm:internal/meter
data modify storage gosh_alarm:runtime meters set from storage gosh_alarm:work next
execute if score #peak gosh.al.tmp matches 0 run scoreboard players set #latched gosh.al.tmp 0
execute if score #shot gosh.al.tmp matches 1 unless data storage gosh_alarm:work eye{alive:0} run function gosh_alarm:internal/ordinary
execute if score #ring gosh.al.tmp matches 0 if score #peak gosh.al.tmp matches 120.. if score #latched gosh.al.tmp matches 0 run function gosh_alarm:internal/ordinary
