# 只移动无客户端模型的 marker。回读坐标，防止定位失败时在调用者脚下生成。
data modify entity @s Pos set from storage gosh_enemy:work unit.pos
data modify storage gosh_enemy:work cmp set from entity @s Pos
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.pos
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work fail set value "invalid_position"
execute if score #diff gosh.en.tmp matches 0 at @s if loaded ~ ~ ~ run scoreboard players set #ok gosh.en.tmp 1
execute if score #ok gosh.en.tmp matches 1 if data storage gosh_enemy:work member{source:"wave"} at @s run function gosh_enemy:internal/wave/landing
# 同点额外成员也须寻找有支撑的净空位置。首名严格遵守作者坐标。
execute if score #ok gosh.en.tmp matches 1 if data storage gosh_enemy:work member.slot unless data storage gosh_enemy:work member{slot:1} at @s run function gosh_enemy:internal/wave/landing
# 增援可能已把 marker 移至相邻空位，必须重新取其当前位置。
execute if score #ok gosh.en.tmp matches 1 run data modify storage gosh_enemy:work fail set value "init_failed"
execute if score #ok gosh.en.tmp matches 1 at @s run function gosh_enemy:internal/spawn/summon
kill @s
