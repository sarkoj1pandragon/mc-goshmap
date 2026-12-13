# 清除半成品，再把受影响物品逐格还原，包括原本位于副手的物品。
execute if score #replace1 gosh.lo.tmp matches 1 run clear @s tacz:modern_kinetic_gun{gosh_loadout_issued:1b,gosh_loadout_slot:1b}
execute if score #replace2 gosh.lo.tmp matches 1 run clear @s tacz:modern_kinetic_gun{gosh_loadout_issued:1b,gosh_loadout_slot:2b}
execute unless score #mode gosh.lo.tmp matches 2 unless score #d30_06 gosh.lo.tmp matches 0 run clear @s tacz:ammo{AmmoId:"tacz:30_06"}
execute unless score #mode gosh.lo.tmp matches 2 unless score #d9mm gosh.lo.tmp matches 0 run clear @s tacz:ammo{AmmoId:"tacz:9mm"}
execute unless score #mode gosh.lo.tmp matches 2 unless score #d12g gosh.lo.tmp matches 0 run clear @s tacz:ammo{AmmoId:"tacz:12g"}
execute unless score #mode gosh.lo.tmp matches 2 unless score #d762x39 gosh.lo.tmp matches 0 run clear @s tacz:ammo{AmmoId:"tacz:762x39"}
execute if data storage gosh_loadout:work backup[0] run function gosh_loadout:internal/settle/put_back
data modify storage gosh_protocol:call result set value {ok:0b,reason:"verification_failed"}
tellraw @s {"text":"整备校验失败，本次变更已撤销。请确认两槽实物都在身上。","color":"red"}
