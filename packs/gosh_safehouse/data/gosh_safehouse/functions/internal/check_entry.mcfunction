# 室内边界判定（x=-6..6, y=0..4, z=-5..2），采用边沿触发，留在屋里不重复触发。
tag @a remove gosh.sh.now_in
tag @a[x=-6,y=0,z=-5,dx=12,dy=4,dz=7] add gosh.sh.now_in
execute as @a[tag=gosh.sh.now_in] unless score @s gosh.sh.in matches 1 run function gosh_safehouse:internal/on_enter
scoreboard players set @a[tag=gosh.sh.now_in] gosh.sh.in 1
scoreboard players set @a[tag=!gosh.sh.now_in] gosh.sh.in 0
