function gosh_chapter:internal/scene/s1/arrive
execute if score #s1_arrive_ok gosh.ch.tmp matches 1 run function gosh_chapter:internal/scene/s1/respawn
execute if score #s1_arrive_ok gosh.ch.tmp matches 1 run data modify storage gosh_chapter:state pending.step set value "arrived"
execute if score #s1_arrive_ok gosh.ch.tmp matches 1 run data modify storage gosh_chapter:state pending.warned set value 0b
execute if score #s1_arrive_ok gosh.ch.tmp matches 1 at @s run playsound gosh:car_start_drive block @s ~ ~ ~ 0.92 1
execute if score #s1_arrive_ok gosh.ch.tmp matches 1 run return 0
function gosh_chapter:internal/scene/s0/door
execute if score #door_ok gosh.ch.tmp matches 1 run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"未能确认抵达加油站，出车已取消。","color":"gray"}]
execute if score #door_ok gosh.ch.tmp matches 1 run data remove storage gosh_chapter:state pending
execute if score #door_ok gosh.ch.tmp matches 1 run return 0
execute unless data storage gosh_chapter:state pending{warned:1b} run tellraw @s [{"text":"[章节] ","color":"aqua"},{"text":"无法确认到达位置，请前往加油站或返回 204 室车门核对。","color":"gray"}]
execute unless data storage gosh_chapter:state pending{warned:1b} run data modify storage gosh_chapter:state pending.warned set value 1b
