# 记录玩家脚下实际经过的门洞，踏出内侧才保存。
execute store result score #pass gosh.ch.tmp run data get entity @s Pos[0]
execute if score #pass gosh.ch.tmp matches 372 run data modify storage gosh_chapter:state run.facts.warehouse.west_threshold set value 1b
execute unless data storage gosh_chapter:state run.facts.warehouse.west_threshold run return 0
execute unless score #pass gosh.ch.tmp matches 373..375 run return 0
data modify storage gosh_chapter:work entry set value "west"
function gosh_chapter:internal/warehouse/inside
