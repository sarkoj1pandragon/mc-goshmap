# 只在切区或重载后展开一次。每次重建都从稳定 ID 和成员序号核对回执。
data modify storage gosh_spawn:runtime pending set value []
data modify storage gosh_spawn:work points set from storage gosh_spawn:work z.points
execute if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/queue/point
