data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context.zone
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work adopting[0].zone
data modify storage gosh_enemy:work adopting[0].zone_epoch set from storage gosh_enemy:work req.context.zone_epoch
execute if score #diff gosh.en.tmp matches 0 run data modify storage gosh_enemy:work s.members append from storage gosh_enemy:work adopting[0]
data remove storage gosh_enemy:work adopting[0]
execute if data storage gosh_enemy:work adopting[0] run function gosh_enemy:internal/field/adopt_next
