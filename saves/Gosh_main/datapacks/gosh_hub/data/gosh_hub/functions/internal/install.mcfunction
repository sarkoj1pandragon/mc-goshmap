execute unless dimension minecraft:overworld run tellraw @s {"text":"[起始小屋] 请在主世界指定地板坐标。","color":"red"}
execute unless dimension minecraft:overworld run return 0
execute if data storage gosh_hub:state {installed:1b} run tellraw @s {"text":"[起始小屋] 已安装。原地重建请用 /function gosh_hub:api/rebuild。","color":"red"}
execute if data storage gosh_hub:state {installed:1b} run return 0
execute if entity @e[type=minecraft:marker,tag=gosh.hub.origin,tag=gosh.hub.marker,distance=0..,limit=1] run tellraw @s {"text":"[起始小屋] 已存在小屋原点，已取消重复建造。","color":"red"}
execute if entity @e[type=minecraft:marker,tag=gosh.hub.origin,tag=gosh.hub.marker,distance=0..,limit=1] run return 0
execute align xyz run function gosh_hub:internal/build/install
