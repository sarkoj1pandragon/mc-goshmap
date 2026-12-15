# 管理员确认客户端已装齐 RS-06～RS-15 后执行。
# 只登记这十套，绝不在加载或校验时自动登记。
function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/test/register_rs06_15
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
