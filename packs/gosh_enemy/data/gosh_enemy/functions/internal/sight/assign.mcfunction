# 所有正式普通点都检查视野。白盒和增援仍走模组逻辑。
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run tag @s add gosh.en.gate
execute if data storage gosh_enemy:work unit{actor_id:"RS-06"} if data storage gosh_enemy:work unit.watch_z run tag @s add gosh.en.spider
execute if entity @s[tag=gosh.en.spider] run data modify storage gosh_enemy:work s.watch_z set from storage gosh_enemy:work unit.watch_z
# 线路标签只来自正式点，由 KubeJS 按点独立驱动。白盒与增援不进入此函数。
execute if data storage gosh_enemy:work unit.patrol run data modify entity @s Tags append from storage gosh_enemy:work unit.patrol
execute if data storage gosh_enemy:work unit.patrol run tag @s add gosh.en.patrol
execute if data storage gosh_enemy:work unit.patrol if data storage gosh_enemy:work unit{actor_id:"RS-05"} run tag @s add gosh.en.static
tag @s add gosh.en.sentry
execute if data storage gosh_enemy:work unit{id:"s2a_sparky",actor_id:"RS-12"} run tag @s add gosh.en.sparky
execute if data storage gosh_enemy:work unit{id:"s2b_vestibule",actor_id:"RS-10"} run tag @s add gosh.en.ambush
# 警戒中补刷也先巡逻，避免脚本在首次目视判定前把新兵当作已交战。
execute if entity @s[tag=gosh.en.patrol] run tag @s add gosh.en.walk
data merge entity @s {NoAI:1b}
execute if entity @s[tag=gosh.en.patrol] run function gosh_enemy:internal/route/assign
function gosh_enemy:internal/sight/high
