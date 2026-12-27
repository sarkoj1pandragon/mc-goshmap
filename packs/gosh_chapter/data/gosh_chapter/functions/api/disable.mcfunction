execute if data storage gosh_chapter:state pending{step:"countdown"} run function gosh_chapter:internal/transition/cancel_countdown
execute if data storage gosh_chapter:state pending{kind:"epilogue"} run function gosh_chapter:internal/epilogue/clear
data modify storage gosh_chapter:state enabled set value 0b
data modify storage gosh_chapter:runtime info.state set value "standby"
function gosh_core:api/refresh
data modify storage gosh_protocol:call result set value {ok:1b,state:"disabled"}
