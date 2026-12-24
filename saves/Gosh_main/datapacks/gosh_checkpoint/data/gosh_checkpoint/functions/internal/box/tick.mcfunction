# 在已加载点位按需补齐交互实体。原版箱与货仓定位牌均不改写。
scoreboard players add #tick gosh.cp.tmp 1
execute unless score #tick gosh.cp.tmp matches 10.. run return 0
scoreboard players set #tick gosh.cp.tmp 0
execute unless data storage gosh_checkpoint:runtime info{state:"active"} run function gosh_checkpoint:internal/box/hide
execute unless data storage gosh_checkpoint:runtime info{state:"active"} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_checkpoint:internal/box/hide
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run return 0
execute in minecraft:overworld positioned 5.5 0 -505.5 as @p[distance=..40] if block 5 0 -506 minecraft:chest run function gosh_checkpoint:internal/box/place
execute in minecraft:overworld positioned 380.5 0 -23.5 as @p[distance=..40] run function gosh_checkpoint:internal/box/warehouse
