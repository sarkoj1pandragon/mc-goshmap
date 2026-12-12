# gosh:chapter1/repair_workbenches
# Rebuild the three TaCZ workstations and restore their block-entity ids.
# Safe to run repeatedly after /reload or after a workstation was broken.

execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-5 ~1 ~-2 tacz:workbench_a[facing=east]{BlockId:"tacz:ammo_workbench"} replace
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-5 ~1 ~-1 tacz:workbench_c[facing=east,half=lower]{BlockId:"tacz:attachment_workbench"} replace
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-5 ~2 ~-1 tacz:workbench_c[facing=east,half=upper]{BlockId:"tacz:attachment_workbench"} replace
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-5 ~1 ~1 tacz:gun_smith_table[facing=north,part=foot]{BlockId:"tacz:gun_smith_table"} replace
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-5 ~1 ~2 tacz:gun_smith_table[facing=north,part=head]{BlockId:"tacz:gun_smith_table"} replace

tellraw @s [{"text":"[gosh] 安全屋工作台已修复，请重新右键打开界面。","color":"green"}]
