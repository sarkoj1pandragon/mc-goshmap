# 失联缓冲只属于该巡逻员，不改变目击进度。真正丢失目标 20 刻后才交还路线。
execute if score @s gosh.en.tmp matches 1.. run scoreboard players remove @s gosh.en.tmp 1
execute if score @s gosh.en.tmp matches 1.. run scoreboard players set #allow gosh.en.tmp 1
execute if score #allow gosh.en.tmp matches 1 run return 0
# 独立试玩版由当前位置走向上次未到的路点，沿途仍要检查脚下和净空。
execute if score @s gosh.en.route matches 17..46 run return 0
# KubeJS 会从原路线断点续走。追出两格以上时留给模组自主行动，每半秒再检查。
data remove storage gosh_enemy:work center
execute on passengers if entity @s[type=minecraft:marker,tag=gosh.en.watch] run data modify storage gosh_enemy:work center set from entity @s data.departure
execute unless data storage gosh_enemy:work center[2] run return 0
scoreboard players set #radius gosh.en.tmp 2
function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 0 run scoreboard players set @s gosh.en.tmp 10
execute if score #inside gosh.en.tmp matches 0 run scoreboard players set #allow gosh.en.tmp 1
