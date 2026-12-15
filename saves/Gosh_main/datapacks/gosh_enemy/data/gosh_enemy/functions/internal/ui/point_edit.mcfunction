# 点号选择只读。下轮停用和恢复复用录点时的写回、容量检查和提交逻辑。
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.points
data remove storage gosh_enemy:work selected
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/ui/point_find
execute unless data storage gosh_enemy:work selected run data modify storage gosh_enemy:work out.reason set value "not_recorded"
execute unless data storage gosh_enemy:work selected run return 0
execute if score #click gosh.en.tmp matches 73 unless data storage gosh_enemy:work selected.pause run data modify storage gosh_enemy:work selected.pause set value 1b
execute if score #click gosh.en.tmp matches 74 run data remove storage gosh_enemy:work selected.pause
data modify storage gosh_enemy:work out.reason set value "enabled"
execute if data storage gosh_enemy:work selected{pause:1b} run data modify storage gosh_enemy:work out.reason set value "pending"
execute if data storage gosh_enemy:work selected{pause:2b} run data modify storage gosh_enemy:work out.reason set value "paused"
execute unless score #click gosh.en.tmp matches 73..74 run return 0
data modify storage gosh_enemy:work unit set from storage gosh_enemy:work selected
data modify storage gosh_enemy:work kind set value "point"
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.points
data modify storage gosh_enemy:work edited set value []
function gosh_enemy:internal/point/upsert
data modify storage gosh_enemy:work z.points set from storage gosh_enemy:work edited
function gosh_enemy:internal/point/save
