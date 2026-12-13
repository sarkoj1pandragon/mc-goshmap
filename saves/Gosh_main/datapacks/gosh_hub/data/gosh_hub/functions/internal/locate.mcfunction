# 原点未加载时保留所有数据。
data remove storage gosh_hub:runtime site_ready
execute in minecraft:overworld unless entity @e[type=minecraft:marker,tag=gosh.hub.origin,tag=gosh.hub.marker,distance=0..,limit=1] run tellraw @s {"text":"未找到起始小屋原点，请确认已安装并靠近小屋。","color":"red"}
execute in minecraft:overworld at @e[type=minecraft:marker,tag=gosh.hub.origin,tag=gosh.hub.marker,distance=0..,limit=1] align xyz run function gosh_hub:internal/build/check_site
