# 旧版 1A 的长倒计时不再有效。在场的旧增援也能进入新追击流程。
execute if score @s gosh.en.order matches 1..18 run scoreboard players remove @s gosh.en.order 1
execute if score @s gosh.en.order matches 1..17 run return 0
scoreboard players reset @s gosh.en.order
# 直接派兵时 guard 可能没有赶上本区解锁，恢复它自己的配速。hold 不进入此函数。
execute if entity @s[tag=gosh.en.guard] run function gosh_enemy:internal/entity/unlock
tag @s add gosh.en.pursue
