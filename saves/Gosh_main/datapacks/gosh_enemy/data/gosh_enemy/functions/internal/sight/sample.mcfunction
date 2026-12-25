# 单人模式。查询与 AI 共用本刻观测，不使用巡逻脚本隔几刻才刷新的 visible。
scoreboard players operation @s gosh.en.eyeTick = #eyeNow gosh.en.tmp
scoreboard players set @s gosh.en.eye 0
execute unless entity @p[gamemode=!creative,gamemode=!spectator] run return 0
execute if entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] run function gosh_enemy:internal/sight/crossing
# 水平朝向与目标方向都是单位向量。差长 ≤ 1 即夹角 ≤ 60°，近身 2.5 格允许背后目视。
scoreboard players set #cone gosh.en.tmp 0
execute if entity @p[gamemode=!creative,gamemode=!spectator,distance=..2.5] run scoreboard players set #cone gosh.en.tmp 1
execute if score #cone gosh.en.tmp matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s rotated ~ 0 positioned ^ ^ ^-1 if entity @s[distance=..1.0001] run scoreboard players set #cone gosh.en.tmp 1
execute unless score #cone gosh.en.tmp matches 1 run return 0
scoreboard players set #allow gosh.en.tmp 0
function gosh_enemy:internal/sight/check
scoreboard players operation @s gosh.en.eye = #allow gosh.en.tmp
