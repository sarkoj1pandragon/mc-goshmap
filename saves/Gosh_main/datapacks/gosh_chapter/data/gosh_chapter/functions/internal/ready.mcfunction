data modify storage gosh_chapter:runtime info.optional_missing set value []
data remove storage gosh_chapter:runtime previous_inv
data modify storage gosh_chapter:runtime info.missing set value []
data modify storage gosh_chapter:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_chapter"}
function gosh_core:api/ready
execute unless data storage gosh_chapter:state run run data modify storage gosh_chapter:state run set value {id:0,started:0b,chapter_stage:0,checkpoint:0,scene:"none",settled:0b,visits:{s1:{visited:0b},s2:{visited:0b}},facts:{},elapsed:0}
execute unless data storage gosh_chapter:state next_run run data modify storage gosh_chapter:state next_run set value 1
execute unless data storage gosh_chapter:state next_op run data modify storage gosh_chapter:state next_op set value 1
execute unless data storage gosh_chapter:state debug run data modify storage gosh_chapter:state debug set value 0b
execute unless data storage gosh_chapter:state history run data modify storage gosh_chapter:state history set value []
execute unless data storage gosh_chapter:state resets run data modify storage gosh_chapter:state resets set value {test_a:{last_op:0},test_b:{last_op:0}}
execute unless data storage gosh_chapter:state enabled run data modify storage gosh_chapter:state enabled set value 1b
