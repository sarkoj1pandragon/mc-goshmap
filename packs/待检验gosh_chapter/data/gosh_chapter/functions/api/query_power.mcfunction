data modify storage gosh_protocol:call result set value {ok:0b,reason:"unknown_power"}
execute unless data storage gosh_chapter:state run{scene:"s2"} run return 0
data modify storage gosh_protocol:call result set value {ok:1b,power_cut:0b}
execute if data storage gosh_chapter:state run.facts.power_cut run data modify storage gosh_protocol:call result.power_cut set from storage gosh_chapter:state run.facts.power_cut
