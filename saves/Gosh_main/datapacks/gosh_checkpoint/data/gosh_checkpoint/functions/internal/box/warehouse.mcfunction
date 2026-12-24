execute unless block 380 0 -24 minecraft:dark_oak_sign unless block 380 0 -24 minecraft:air unless block 380 0 -24 minecraft:barrel unless block 380 0 -24 minecraft:chest run return 0
# 立式标牌的上沿高于整格。只调整木桶模型，保留原标牌和方块数据。
execute unless block 380 0 -24 minecraft:barrel unless block 380 0 -24 minecraft:chest unless entity @e[type=minecraft:block_display,tag=gosh.cp.crate,distance=..1] run summon minecraft:block_display ~-0.5 ~ ~-0.5 {Tags:["gosh.cp.crate"],block_state:{Name:"minecraft:barrel",Properties:{facing:"up",open:"false"}},transformation:{translation:[0f,0f,0f],scale:[1f,1.1f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
function gosh_checkpoint:internal/box/place
