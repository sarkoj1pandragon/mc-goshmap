# 小屋和公路都要在主世界可建造范围内。
data remove storage gosh_hub:runtime site_ready
execute if predicate gosh_hub:build_height if loaded ~-12 ~ ~-10 if loaded ~12 ~12 ~-10 if loaded ~-12 ~12 ~12 if loaded ~12 ~ ~12 if loaded ~-26 ~ ~12 if loaded ~26 ~ ~12 if loaded ~-26 ~ ~21 if loaded ~26 ~3 ~21 run data modify storage gosh_hub:runtime site_ready set value 1b
execute unless data storage gosh_hub:runtime site_ready run tellraw @s {"text":"请靠近建造区域，确认区块已加载、地板高度在 -64 到 307 之间。","color":"red"}
