data modify storage gosh_spawn:work point set from storage gosh_spawn:work queue[0].point
scoreboard players set #inside gosh.sp.tmp 1
# 入区与楼梯底由 spatial/scan 校验。整区模式下直接处理所有待生成成员。
execute if data storage gosh_spawn:work z{mode:"distance"} run function gosh_spawn:internal/spatial/near
scoreboard players set #done gosh.sp.tmp 0
execute if score #inside gosh.sp.tmp matches 1 run function gosh_spawn:internal/queue/spawn
execute if score #done gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work remaining append from storage gosh_spawn:work queue[0]
data remove storage gosh_spawn:work queue[0]
execute if data storage gosh_spawn:work queue[0] run function gosh_spawn:internal/queue/next
