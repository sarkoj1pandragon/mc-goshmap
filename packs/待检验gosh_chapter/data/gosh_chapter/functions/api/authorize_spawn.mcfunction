# 只在 Chapter 正在调用 Spawn 时同步回送。离线、调试、停用及外部重放均无授权。
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"unauthorized"}
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
execute if data storage gosh_chapter:state {debug:1b} run return 0
execute unless data storage gosh_chapter:state run{started:1b} run return 0
execute unless data storage gosh_chapter:work authorization.zone run return 0
function gosh_chapter:internal/check_owner
execute unless score #owner_match gosh.ch.tmp matches 1 run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.order set from storage gosh_chapter:work authorization
