# 不对外暴露点位配置或可修改的成员表。
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work out.context set from storage gosh_enemy:state field.context
data modify storage gosh_enemy:work out.consumed set from storage gosh_enemy:state field.consumed
data modify storage gosh_enemy:work out.stopped set from storage gosh_enemy:state field.stopped
data modify storage gosh_enemy:work out.cleared set from storage gosh_enemy:state field.cleared
data modify storage gosh_enemy:work out.reinforced_round set from storage gosh_enemy:state field.reinforced_round
data modify storage gosh_enemy:work out.legacy set from storage gosh_enemy:state field.legacy
execute store result storage gosh_enemy:work out.occupied int 1 run data get storage gosh_enemy:state field.members
