# 此处执行位置已经包含偏移。即使中心安全，也不允许向玩家偏移后落入 12 格内。
execute if score #scene gosh.en.tmp matches 3 if data storage gosh_enemy:work member{source:"wave"} if entity @a[distance=..12] run return 0
tp @s ~ ~ ~
data modify storage gosh_enemy:work unit.pos set from entity @s Pos
scoreboard players set #ok gosh.en.tmp 1
