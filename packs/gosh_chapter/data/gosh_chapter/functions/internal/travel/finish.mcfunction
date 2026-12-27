# 只在传送及存点都成功后治疗一次。背包满时，补发物资不重复治疗。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
execute unless block -17 1 -377 minecraft:black_stained_glass run return 0
execute unless loaded 382 0 36 run return 0
execute unless block 382 0 36 minecraft:air unless block 382 0 36 minecraft:dark_oak_sign run return 0
execute unless block 382 1 36 minecraft:air run return 0
execute if block 382 -1 36 #minecraft:replaceable run return 0
execute if block 382 -1 36 minecraft:water run return 0
execute if block 382 -1 36 minecraft:lava run return 0
data modify storage gosh_chapter:work target set value {scene:"s2"}
data remove storage gosh_chapter:work visit
function gosh_chapter:internal/jump/prepare
data remove storage gosh_protocol:call result
execute unless data storage gosh_chapter:work visit.op run return 0
execute store success score #land gosh.ch.tmp run tp @s 382.5 0 36.5 180 0
execute unless score #land gosh.ch.tmp matches 1 run return 0
execute positioned 382.5 0 36.5 if entity @s[distance=..1] store success score #arrived gosh.ch.tmp run spawnpoint @s 382 0 36 180
execute unless score #arrived gosh.ch.tmp matches 1 run tp @s -16.5 0 -375.5 180 0
execute unless score #arrived gosh.ch.tmp matches 1 run return 0
data modify storage gosh_chapter:state run.visits.s2 set from storage gosh_chapter:work visit
data remove storage gosh_chapter:state run.spawn
data modify storage gosh_chapter:state run merge value {chapter_stage:30,checkpoint:30,scene:"s2",safe:1b,respawn:"s2"}
effect give @s minecraft:instant_health 1 10 true
function gosh_chapter:internal/kills/context
title @s actionbar {"text":"CP-30 · 货仓入口已保存","color":"green"}
execute at @s run playsound gosh:car_start_drive block @s ~ ~ ~ 0.92 1
execute at @s run function gosh_chapter:internal/ration/warehouse
execute unless data storage gosh_chapter:state run.ration_wait run function gosh_chapter:internal/jump/notice
