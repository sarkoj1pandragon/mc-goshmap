# 车库内墙以内，地面到二格净空，排除屋顶和地下。只判剧情检查点。
execute store result score #gx gosh.ch.tmp run data get entity @s Pos[0]
execute unless score #gx gosh.ch.tmp matches -15..15 run return 0
execute store result score #gz gosh.ch.tmp run data get entity @s Pos[2]
execute unless score #gz gosh.ch.tmp matches -515..-503 run return 0
execute store result score #gy gosh.ch.tmp run data get entity @s Pos[1]
execute unless score #gy gosh.ch.tmp matches 0..2 run return 0
data modify storage gosh_chapter:work zone set value "1b"
function gosh_chapter:internal/spawn/dispatch
execute unless data storage gosh_chapter:work accepted run return 0
data modify storage gosh_chapter:state run merge value {chapter_stage:15,checkpoint:15}
tellraw @s {"text":"[章节] 已到北院车库。右键补给箱可补满生命和备弹。","color":"aqua"}
