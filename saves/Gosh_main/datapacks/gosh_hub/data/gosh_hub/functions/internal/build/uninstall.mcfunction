function gosh_hub:internal/build/clear
# 公路只占地板层和两根灯柱。
fill ~-26 ~ ~12 ~26 ~ ~21 minecraft:air
fill ~-14 ~1 ~21 ~-14 ~3 ~21 minecraft:air
fill ~14 ~1 ~21 ~14 ~3 ~21 minecraft:air
kill @e[type=minecraft:marker,tag=gosh.hub.marker,distance=..3]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.1,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.2,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.3,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.4,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.5,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.warp,tag=gosh.warp.6,tag=gosh.protected]
kill @e[type=minecraft:marker,tag=gosh.back,tag=gosh.protected]
data remove storage gosh_hub:waypoints slot1
data remove storage gosh_hub:waypoints slot2
data remove storage gosh_hub:waypoints slot3
data remove storage gosh_hub:waypoints slot4
data remove storage gosh_hub:waypoints slot5
data remove storage gosh_hub:waypoints slot6
data remove storage gosh_hub:waypoints back
data remove storage gosh_hub:state center
data remove storage gosh_hub:state installed
tellraw @s {"text":"已移除起始小屋与传送记录。请确认世界出生点仍安全。","color":"yellow"}
