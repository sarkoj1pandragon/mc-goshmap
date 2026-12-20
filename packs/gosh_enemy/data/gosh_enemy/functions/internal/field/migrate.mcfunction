# 仅从 Enemy 1.1 取回成员、消耗、派兵和代号。旧存档数据保留为只读备份。
data modify storage gosh_enemy:work s set value {code:3,must:0,legacy:1b,context:{scene:"s1",zone_epoch:5},consumed:[]}
data modify storage gosh_enemy:work s.active_round set from storage gosh_enemy:state scenes.s1.active_round
data modify storage gosh_enemy:work s.clear_epoch set from storage gosh_enemy:state scenes.s1.clear_epoch
data modify storage gosh_enemy:work s.stopped set from storage gosh_enemy:state scenes.s1.stopped
data modify storage gosh_enemy:work s.cleared set from storage gosh_enemy:state scenes.s1.cleared
data modify storage gosh_enemy:work s.members set from storage gosh_enemy:state scenes.s1.members
data modify storage gosh_enemy:work s.reinforced_round set from storage gosh_enemy:state scenes.s1.reinforced_round
data modify storage gosh_enemy:work s.power_cut_round set from storage gosh_enemy:state scenes.s1.power_cut_round
data modify storage gosh_enemy:work s.context.round set from storage gosh_enemy:work s.active_round
data modify storage gosh_enemy:work s.context.clear_epoch set from storage gosh_enemy:work s.clear_epoch
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
data modify storage gosh_enemy:work legacy set value []
data modify storage gosh_enemy:work legacy append from storage gosh_enemy:state scenes.s1.zones."1a".points[]
data modify storage gosh_enemy:work legacy append from storage gosh_enemy:state scenes.s1.zones."1b".points[]
execute if data storage gosh_enemy:work legacy[0] run function gosh_enemy:internal/field/legacy_point
data modify storage gosh_enemy:state field set from storage gosh_enemy:work s
