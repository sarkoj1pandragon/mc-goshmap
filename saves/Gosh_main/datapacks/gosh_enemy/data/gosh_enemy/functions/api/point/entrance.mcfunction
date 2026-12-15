function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/point/entrance
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
