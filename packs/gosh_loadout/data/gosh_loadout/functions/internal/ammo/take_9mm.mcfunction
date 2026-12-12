# 先处理整组，剩余数量用二进制常量拆分。
execute if score #amt gosh.lo.tmp matches 60.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 60
execute if score #amt gosh.lo.tmp matches 60.. run scoreboard players remove #amt gosh.lo.tmp 60
execute if score #amt gosh.lo.tmp matches 60.. run function gosh_loadout:internal/ammo/take_9mm
execute if score #amt gosh.lo.tmp matches 32.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 32
execute if score #amt gosh.lo.tmp matches 32.. run scoreboard players remove #amt gosh.lo.tmp 32
execute if score #amt gosh.lo.tmp matches 16.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 16
execute if score #amt gosh.lo.tmp matches 16.. run scoreboard players remove #amt gosh.lo.tmp 16
execute if score #amt gosh.lo.tmp matches 8.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 8
execute if score #amt gosh.lo.tmp matches 8.. run scoreboard players remove #amt gosh.lo.tmp 8
execute if score #amt gosh.lo.tmp matches 4.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 4
execute if score #amt gosh.lo.tmp matches 4.. run scoreboard players remove #amt gosh.lo.tmp 4
execute if score #amt gosh.lo.tmp matches 2.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 2
execute if score #amt gosh.lo.tmp matches 2.. run scoreboard players remove #amt gosh.lo.tmp 2
execute if score #amt gosh.lo.tmp matches 1.. run clear @s tacz:ammo{AmmoId:"tacz:9mm"} 1
execute if score #amt gosh.lo.tmp matches 1.. run scoreboard players remove #amt gosh.lo.tmp 1
