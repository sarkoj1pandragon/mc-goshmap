# 记录玩家脚下实际经过的门洞，踏出内侧才保存。
execute store result score #pass gosh.ch.tmp run data get entity @s Pos[2]
execute if score #pass gosh.ch.tmp matches -20 run data modify storage gosh_chapter:state run.facts.warehouse.front_threshold set value 1b
execute unless data storage gosh_chapter:state run.facts.warehouse.front_threshold run return 0
execute unless score #pass gosh.ch.tmp matches -23..-21 run return 0
data modify storage gosh_chapter:work entry set value "front"
function gosh_chapter:internal/warehouse/inside
