# 只有正式普通点的哨兵使用主动发现门槛，白盒与增援沿用模组行为。
execute if data storage gosh_enemy:work unit{actor_id:"RS-01"} run tag @s add gosh.en.smoke
execute if data storage gosh_enemy:work unit{actor_id:"RS-10"} run tag @s add gosh.en.gate
execute unless entity @s[tag=gosh.en.smoke] unless entity @s[tag=gosh.en.gate] run return 0
tag @s add gosh.en.sentry
execute unless data storage gosh_enemy:state field{alerted:1b} run data merge entity @s {NoAI:1b}
