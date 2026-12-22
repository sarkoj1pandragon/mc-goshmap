# 按场景名查找，不依赖地图编号。取出的记录交给同轮校验，其余留在非活动关列表。
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context.scene
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work pending_scenes[0].context.scene
execute if score #diff gosh.en.tmp matches 0 run data modify storage gosh_enemy:work prior set from storage gosh_enemy:work pending_scenes[0]
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work inactive append from storage gosh_enemy:work pending_scenes[0]
data remove storage gosh_enemy:work pending_scenes[0]
execute if data storage gosh_enemy:work pending_scenes[0] run function gosh_enemy:internal/field/find_scene
