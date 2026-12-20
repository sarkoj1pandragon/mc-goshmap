# 反击与本区警戒优先，离开视野只撤销哨兵本人的主动攻击。
scoreboard players set #allow gosh.en.tmp 0
execute if data storage gosh_enemy:state field{alerted:1b} run scoreboard players set #allow gosh.en.tmp 1
execute on attacker if entity @s[type=minecraft:player] run scoreboard players set #allow gosh.en.tmp 1
execute if entity @s[tag=gosh.en.patrol,tag=!gosh.en.spider,tag=gosh.en.visible] run scoreboard players set #allow gosh.en.tmp 1
execute if score #allow gosh.en.tmp matches 0 if entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] if entity @p[gamemode=!creative,gamemode=!spectator] run function gosh_enemy:internal/sight/crossing
execute if score #allow gosh.en.tmp matches 0 unless entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] if entity @p[gamemode=!creative,gamemode=!spectator] run function gosh_enemy:internal/sight/check
execute if score #allow gosh.en.tmp matches 1 if data entity @s {NoAI:1b} run data merge entity @s {NoAI:0b}
execute if score #allow gosh.en.tmp matches 0 unless data entity @s {NoAI:1b} run data merge entity @s {NoAI:1b}
execute if entity @s[tag=gosh.en.patrol,tag=!gosh.en.walk] if score #allow gosh.en.tmp matches 0 run tag @s add gosh.en.walk
execute if entity @s[tag=gosh.en.walk] if score #allow gosh.en.tmp matches 1 run tag @s remove gosh.en.walk
