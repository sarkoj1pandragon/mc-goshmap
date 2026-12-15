# 管理员确认本地已装齐 RS-01～RS-05 后手动登记，绝不在加载或校验时自动登记。
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work installed set from storage gosh_enemy:state installed_templates
data modify storage gosh_enemy:work spec set value {template:"rs_01_smoke"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_01_smoke"
data modify storage gosh_enemy:work spec set value {template:"rs_02_rye"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_02_rye"
data modify storage gosh_enemy:work spec set value {template:"rs_03_coyote"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_03_coyote"
data modify storage gosh_enemy:work spec set value {template:"rs_04_double"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_04_double"
data modify storage gosh_enemy:work spec set value {template:"rs_05_static"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_05_static"
data modify storage gosh_enemy:state installed_templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work out.installed_templates set from storage gosh_enemy:work installed
