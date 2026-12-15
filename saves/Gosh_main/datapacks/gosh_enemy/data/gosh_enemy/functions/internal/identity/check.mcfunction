function gosh_enemy:internal/identity/read
execute if data storage gosh_enemy:work fail run return 0
data modify storage gosh_enemy:work fail set value "missing_template"
data modify storage gosh_enemy:work templates set from storage gosh_enemy:state installed_templates
execute if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
