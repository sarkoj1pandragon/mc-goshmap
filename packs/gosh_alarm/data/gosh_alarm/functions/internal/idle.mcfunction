execute if data storage gosh_alarm:runtime context run function gosh_alarm:internal/reset
data remove storage gosh_alarm:runtime context
execute if score #mode gosh.al.tmp matches -1 run function gosh_alarm:internal/reset
