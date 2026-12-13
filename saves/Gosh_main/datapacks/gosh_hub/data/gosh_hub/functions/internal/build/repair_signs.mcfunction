function gosh_hub:internal/build/signs
execute if block ~ ~4 ~6 minecraft:dark_oak_wall_sign run tellraw @s {"text":"起始小屋门牌已更新。","color":"green"}
execute unless block ~ ~4 ~6 minecraft:dark_oak_wall_sign run tellraw @s {"text":"门牌缺失或材质已变更，已跳过。","color":"yellow"}
execute if block ~3 ~1 ~11 minecraft:oak_sign run tellraw @s {"text":"起始小屋路牌已更新。","color":"green"}
execute unless block ~3 ~1 ~11 minecraft:oak_sign run tellraw @s {"text":"路牌缺失或材质已变更，已跳过。","color":"yellow"}
