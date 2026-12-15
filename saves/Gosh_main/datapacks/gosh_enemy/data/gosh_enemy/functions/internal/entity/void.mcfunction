# 先摘所有权和见证者，避免虚空伤害冒充阵亡。
execute on passengers if entity @s[type=minecraft:marker,tag=gosh.en.watch] run kill @s
tag @s remove gosh.en.owned
tag @s remove gosh.enemy
tag @s remove gosh.hostile
tag @s remove gosh.en.init
data merge entity @s {Silent:1b,DeathLootTable:"minecraft:empty",HandDropChances:[0f,0f],ArmorDropChances:[0f,0f,0f,0f],HandItems:[{},{}],ArmorItems:[{},{},{},{}]}
tp @s ~ -512 ~
