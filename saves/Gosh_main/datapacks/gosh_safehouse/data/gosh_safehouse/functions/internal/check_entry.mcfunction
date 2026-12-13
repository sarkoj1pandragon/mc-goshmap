# 坐标相对于房间锚点，dx/dy/dz 将玩家限定在当前维度。
execute align xyz positioned ~-6 ~0 ~-5 run tag @a[dx=12,dy=4,dz=7] add gosh.sh.now_in
execute as @a[tag=gosh.sh.now_in] unless score @s gosh.sh.in matches 1 run function gosh_safehouse:internal/on_enter
scoreboard players set @a[tag=gosh.sh.now_in] gosh.sh.in 1
