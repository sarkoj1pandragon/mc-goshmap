# 保存回屋坐标，区块卸载后仍可返回。
kill @e[type=minecraft:marker,tag=gosh.hub.marker,tag=!gosh.hub.origin,distance=..3]
summon minecraft:marker ~0.5 ~1.0625 ~0.5 {Tags:["gosh.hub.center","gosh.hub.marker"]}
data modify storage gosh_hub:state center set from entity @e[type=minecraft:marker,tag=gosh.hub.center,tag=gosh.hub.marker,distance=..2,limit=1] Pos
data modify storage gosh_hub:state installed set value 1b
