# 管理员确认本地已装齐 RS-06～RS-15 后手动登记，绝不在加载或校验时自动登记。
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work installed set from storage gosh_enemy:state installed_templates
data modify storage gosh_enemy:work spec set value {template:"rs_06_spider"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_06_spider"
data modify storage gosh_enemy:work spec set value {template:"rs_07_white"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_07_white"
data modify storage gosh_enemy:work spec set value {template:"rs_08_cuff"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_08_cuff"
data modify storage gosh_enemy:work spec set value {template:"rs_09_bleach"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_09_bleach"
data modify storage gosh_enemy:work spec set value {template:"rs_10_gate"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_10_gate"
data modify storage gosh_enemy:work spec set value {template:"rs_11_fence"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_11_fence"
data modify storage gosh_enemy:work spec set value {template:"rs_12_sparky"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_12_sparky"
data modify storage gosh_enemy:work spec set value {template:"rs_13_lens"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_13_lens"
data modify storage gosh_enemy:work spec set value {template:"rs_14_ironclad"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_14_ironclad"
data modify storage gosh_enemy:work spec set value {template:"rs_15_butcher"}
data modify storage gosh_enemy:work templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work fail set value "missing_template"
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work installed append value "rs_15_butcher"
data modify storage gosh_enemy:state installed_templates set from storage gosh_enemy:work installed
data modify storage gosh_enemy:work out.installed_templates set from storage gosh_enemy:work installed
