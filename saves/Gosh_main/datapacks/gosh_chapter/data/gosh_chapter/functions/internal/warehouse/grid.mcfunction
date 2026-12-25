data modify storage gosh_protocol:call packet set value {power_cut:0b}
data modify storage gosh_protocol:call packet.context set from storage gosh_chapter:state run.spawn
execute if data storage gosh_chapter:state run.facts{power_cut:1b} run data modify storage gosh_protocol:call packet.power_cut set value 1b
function gosh_enemy:api/field/power
data modify storage gosh_chapter:work grid set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
