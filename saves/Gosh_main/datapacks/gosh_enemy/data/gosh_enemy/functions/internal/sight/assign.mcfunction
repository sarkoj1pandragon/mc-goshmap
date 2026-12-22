# 只有正式普通点的哨兵使用主动发现门槛，白盒与增援沿用模组行为。
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run tag @s add gosh.en.gate
execute if data storage gosh_enemy:work unit{actor_id:"RS-06"} if data storage gosh_enemy:work unit.watch_z run tag @s add gosh.en.spider
execute if entity @s[tag=gosh.en.spider] run data modify storage gosh_enemy:work s.watch_z set from storage gosh_enemy:work unit.watch_z
# 线路标签只来自正式点，由 KubeJS 按点独立驱动。白盒与增援不进入此函数。
execute if data storage gosh_enemy:work unit.patrol run data modify entity @s Tags append from storage gosh_enemy:work unit.patrol
execute if data storage gosh_enemy:work unit.patrol run tag @s add gosh.en.patrol
execute if data storage gosh_enemy:work unit.patrol if data storage gosh_enemy:work unit{actor_id:"RS-05"} run tag @s add gosh.en.static
execute unless entity @s[tag=gosh.en.patrol] unless entity @s[tag=gosh.en.smoke] unless entity @s[tag=gosh.en.gate] unless entity @s[tag=gosh.en.spider] run return 0
tag @s add gosh.en.sentry
execute unless data storage gosh_enemy:state field{alerted:1b} run data merge entity @s {NoAI:1b}
