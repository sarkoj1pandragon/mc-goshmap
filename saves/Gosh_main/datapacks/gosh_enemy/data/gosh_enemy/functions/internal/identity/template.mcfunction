data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work templates[0]
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.template
execute if score #diff gosh.en.tmp matches 0 run data remove storage gosh_enemy:work fail
data remove storage gosh_enemy:work templates[0]
execute if data storage gosh_enemy:work fail if data storage gosh_enemy:work templates[0] run function gosh_enemy:internal/identity/template
