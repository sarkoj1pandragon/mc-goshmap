# 调试：发放测试枪械（验证 TaCZ 资源与射击）
# AK47 默认全自动，M700 单发栓动
give @a tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b} 1
give @a tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b} 1
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"已发放 AK47 + M700，试着开一枪","color":"green"}]
