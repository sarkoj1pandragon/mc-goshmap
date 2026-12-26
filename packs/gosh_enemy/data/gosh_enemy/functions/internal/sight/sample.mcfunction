# 单人模式。查询与 AI 共用本刻观测，不使用巡逻脚本隔几刻才刷新的 visible。
scoreboard players operation @s gosh.en.eyeTick = #eyeNow gosh.en.tmp
scoreboard players set @s gosh.en.eye 0
execute unless entity @p[gamemode=!creative,gamemode=!spectator] run return 0
execute if entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] run function gosh_enemy:internal/sight/crossing
# 近身 2.5 格允许背后目视，仍需经过距离和视线检查。其余位置按本刻的片区状态检查水平视角。
scoreboard players set #cone gosh.en.tmp 0
execute if entity @p[gamemode=!creative,gamemode=!spectator,distance=..2.5] run scoreboard players set #cone gosh.en.tmp 1
execute if score #cone gosh.en.tmp matches 0 facing entity @p[gamemode=!creative,gamemode=!spectator] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s rotated ~ 0 positioned ^ ^ ^-1 run function gosh_enemy:internal/sight/cone
execute unless score #cone gosh.en.tmp matches 1 run return 0
scoreboard players set #allow gosh.en.tmp 0
function gosh_enemy:internal/sight/check
scoreboard players operation @s gosh.en.eye = #allow gosh.en.tmp
