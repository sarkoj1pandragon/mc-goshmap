function gosh_safehouse:internal/close_sessions
execute in minecraft:overworld at @e[tag=gosh.safehouse.anchor,limit=1] align xyz run function gosh_safehouse:internal/rack/clear_blocks
execute in minecraft:overworld at @e[tag=gosh.safehouse.anchor,limit=1] run fill ~-16 ~0 ~-12 ~16 ~12 ~18 minecraft:air
execute in minecraft:overworld at @e[tag=gosh.safehouse.anchor,limit=1] run fill ~-16 ~-1 ~-12 ~16 ~-1 ~18 minecraft:sand
kill @e[tag=gosh.safehouse.entity]
kill @e[tag=gosh.safehouse.marker]
data remove storage gosh_safehouse:state installed
scoreboard players set @a gosh.sh.in 0
tellraw @s [{"text":"[GOSH 安全屋] 已移除安全屋建筑与实体，功能包仍保持注册状态。","color":"yellow"}]
data remove storage gosh_safehouse:state schema_version
