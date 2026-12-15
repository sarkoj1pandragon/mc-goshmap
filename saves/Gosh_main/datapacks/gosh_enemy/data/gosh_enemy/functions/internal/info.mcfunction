data modify storage gosh_enemy:work out.scene set from storage gosh_enemy:work req.scene
data modify storage gosh_enemy:work out.round set from storage gosh_enemy:work s.active_round
data modify storage gosh_enemy:work out.clear_epoch set from storage gosh_enemy:work s.clear_epoch
data modify storage gosh_enemy:work out.cleared set from storage gosh_enemy:work s.cleared
data modify storage gosh_enemy:work out.stopped set from storage gosh_enemy:work s.stopped
data modify storage gosh_enemy:work out.reinforced set value 0b
execute store result score #sent gosh.en.tmp run data get storage gosh_enemy:work s.reinforced_round
execute if score #round gosh.en.tmp = #sent gosh.en.tmp run data modify storage gosh_enemy:work out.reinforced set value 1b
