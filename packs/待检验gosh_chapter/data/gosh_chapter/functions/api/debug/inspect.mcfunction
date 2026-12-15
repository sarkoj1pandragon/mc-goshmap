data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_in_debug"}
execute unless data storage gosh_chapter:state {debug:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:1b,debug:1b}
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state sandbox.stage
