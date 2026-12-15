# 管理员确认客户端已配置 RS-01～RS-05 五套模板并重启后执行；只登记这五套，绝不在加载或校验时自动登记。
function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/test/register_rs01_05
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
