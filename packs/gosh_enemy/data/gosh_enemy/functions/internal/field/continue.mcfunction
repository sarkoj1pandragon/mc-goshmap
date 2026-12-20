# 换区不换轮，保存派兵记录和已消耗的点。旧版存档只沿用获授权片区的成员。
execute if data storage gosh_enemy:work prior{stopped:1b} run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context.run_id
execute if data storage gosh_enemy:work prior.context.run_id store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work prior.context.run_id
execute if data storage gosh_enemy:work prior.context.run_id if score #diff gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context.clear_epoch
execute if data storage gosh_enemy:work prior.context.clear_epoch store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work prior.context.clear_epoch
execute if data storage gosh_enemy:work prior.context.clear_epoch if score #diff gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:work s.consumed set from storage gosh_enemy:work prior.consumed
data modify storage gosh_enemy:work s.reinforced_round set from storage gosh_enemy:work prior.reinforced_round
data modify storage gosh_enemy:work s.power_cut_round set from storage gosh_enemy:work prior.power_cut_round
execute if data storage gosh_enemy:work prior.legacy run function gosh_enemy:internal/field/adopt
data modify storage gosh_enemy:work s.resume set value 1b
