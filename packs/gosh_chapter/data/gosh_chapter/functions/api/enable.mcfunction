# 先确保 ready 初始化完成并写入启用位，再切换运行态并刷新目录。
execute unless data storage gosh_chapter:runtime info.id run function gosh_chapter:internal/probe
execute if data storage gosh_chapter:runtime {info:{state:"standby"}} unless data storage gosh_chapter:state run run function gosh_chapter:internal/ready
data modify storage gosh_chapter:state enabled set value 1b
execute if data storage gosh_chapter:runtime {info:{state:"standby"}} run function gosh_chapter:internal/start
function gosh_core:api/refresh
data modify storage gosh_protocol:call result set value {ok:1b,state:"active",enabled:1b}
data modify storage gosh_protocol:call result.state set from storage gosh_chapter:runtime info.state
function gosh_chapter:api/status
