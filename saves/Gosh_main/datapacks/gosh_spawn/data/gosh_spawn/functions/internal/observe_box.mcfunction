# 与 spatial/box 相同的脚下方块和半开区间，使用独立临时字段，不改扫描现场。
execute store result score #watch_x0 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].min[0]
execute store result score #watch_x1 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].max[0]
execute store result score #watch_y0 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].min[1]
execute store result score #watch_y1 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].max[1]
execute store result score #watch_z0 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].min[2]
execute store result score #watch_z1 gosh.sp.tmp run data get storage gosh_spawn:work watch_boxes[0].max[2]
execute if score #watch_x gosh.sp.tmp >= #watch_x0 gosh.sp.tmp if score #watch_x gosh.sp.tmp < #watch_x1 gosh.sp.tmp if score #watch_y gosh.sp.tmp >= #watch_y0 gosh.sp.tmp if score #watch_y gosh.sp.tmp < #watch_y1 gosh.sp.tmp if score #watch_z gosh.sp.tmp >= #watch_z0 gosh.sp.tmp if score #watch_z gosh.sp.tmp < #watch_z1 gosh.sp.tmp run data modify storage gosh_protocol:call result.inside set value 1b
execute if data storage gosh_protocol:call result{inside:1b} run return 0
data remove storage gosh_spawn:work watch_boxes[0]
execute if data storage gosh_spawn:work watch_boxes[0] run function gosh_spawn:internal/observe_box
