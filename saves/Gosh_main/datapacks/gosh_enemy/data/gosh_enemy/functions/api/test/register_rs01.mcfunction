# 管理员确认客户端已配置 rs_01_smoke 并重启后执行；只登记 RS-01，绝不在加载或校验时自动登记。
function gosh_enemy:internal/open
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work installed set from storage gosh_enemy:state installed_templates
data modify storage gosh_enemy:work spec set value {template:"rs_01_smoke"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_01_smoke"
data modify storage gosh_enemy:state installed_templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work out.installed_templates set from storage gosh_enemy:work installed
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
