execute unless entity @s[type=minecraft:player] run return 0
# 兼容尚未保存 center 字段的旧版起始小屋。
execute unless data storage gosh_hub:state center in minecraft:overworld run data modify storage gosh_hub:state center set from entity @e[type=minecraft:marker,tag=gosh.hub.marker,tag=gosh.hub.center,distance=0..,limit=1] Pos
execute unless data storage gosh_hub:state center run tellraw @s {"text":"请先安装小屋，旧版小屋需先靠近一次并执行回屋。","color":"red"}
execute unless data storage gosh_hub:state center run return 0
data modify storage gosh_hub:runtime target set value {dim:"minecraft:overworld"}
data modify storage gosh_hub:runtime target.pos set from storage gosh_hub:state center
function gosh_hub:internal/tp/travel
execute if data storage gosh_hub:runtime {arrived:1b} run tellraw @s {"text":"已回到 GOSH 起始小屋。","color":"green"}
